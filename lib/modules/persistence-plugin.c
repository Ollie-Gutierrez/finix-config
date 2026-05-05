#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/mount.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <limits.h>
#include <pwd.h>
#include <libgen.h>

#include <finit/finit.h>
#include <finit/plugin.h>
#include <finit/log.h>

#define CONF "/etc/finix-persist.conf"
#define MAX_ENTRIES 64
#define BUF (PATH_MAX * 2 + 1)

static char prefix[PATH_MAX];
static int nentries;

struct entry {
	char type;
	char path[512];
	unsigned int mode;
	uid_t uid;
	gid_t gid;
};

static struct entry entries[MAX_ENTRIES];

static void mkdirp(const char *path, mode_t mode)
{
	char buf[BUF], *p;

	if (strlen(path) >= sizeof(buf))
		return;
	strcpy(buf, path);

	for (p = buf + 1; *p; p++) {
		if (*p == '/') {
			*p = '\0';
			mkdir(buf, 0755);
			*p = '/';
		}
	}
	mkdir(buf, mode);
}

static void resolve(const char *user, uid_t *uid, gid_t *gid)
{
	struct passwd *pw;

	if (!user || !*user) {
		*uid = 0;
		*gid = 0;
		return;
	}
	pw = getpwnam(user);
	if (pw) {
		*uid = pw->pw_uid;
		*gid = pw->pw_gid;
	} else {
		logit(LOG_WARNING, "finix-persist: unknown user '%s'", user);
		*uid = 0;
		*gid = 0;
	}
}

static int parse(void)
{
	FILE *f;
	char line[BUF], *p;
	int first = 1;

	f = fopen(CONF, "r");
	if (!f)
		return -1;

	nentries = 0;
	while (fgets(line, sizeof(line), f) && nentries < MAX_ENTRIES) {
		p = line;
		while (*p == ' ' || *p == '\t')
			p++;
		if (!*p || *p == '#' || *p == '\n')
			continue;

		if (first) {
			size_t len = strlen(p);
			if (len >= sizeof(prefix))
				len = sizeof(prefix) - 1;
			memcpy(prefix, p, len);
			prefix[len] = '\0';
			while (len > 0 && (prefix[len - 1] == '\n' || prefix[len - 1] == ' '))
				prefix[--len] = '\0';
			first = 0;
			continue;
		}

		char type, path[512], ms[8], user[64] = "";

		if (sscanf(p, "%c %511s %7s %63s", &type, path, ms, user) < 3)
			continue;
		if (type != 'd' && type != 'f')
			continue;

		resolve(user, &entries[nentries].uid, &entries[nentries].gid);
		entries[nentries].type = type;
		strncpy(entries[nentries].path, path, 511);
		entries[nentries].path[511] = '\0';
		entries[nentries].mode = strtoul(ms, NULL, 8);
		nentries++;
	}

	fclose(f);
	return 0;
}

static void create(void)
{
	char src[BUF], tmp[BUF];
	int i;

	for (i = 0; i < nentries; i++) {
		struct entry *e = &entries[i];
		snprintf(src, sizeof(src), "%s%s", prefix, e->path);

		if (e->type == 'd') {
			mkdirp(src, e->mode);
			chown(src, e->uid, e->gid);
			chmod(src, e->mode);
			mkdirp(e->path, 0755);
		} else {
			strncpy(tmp, src, sizeof(tmp) - 1);
			tmp[sizeof(tmp) - 1] = '\0';
			mkdirp(dirname(tmp), 0755);

			int fd = open(src, O_WRONLY | O_CREAT | O_EXCL, e->mode);
			if (fd >= 0) {
				fchown(fd, e->uid, e->gid);
				fchmod(fd, e->mode);
				close(fd);
			} else if (errno == EEXIST) {
				chown(src, e->uid, e->gid);
				chmod(src, e->mode);
			}

			strncpy(tmp, e->path, sizeof(tmp) - 1);
			tmp[sizeof(tmp) - 1] = '\0';
			mkdirp(dirname(tmp), 0755);

			fd = open(e->path, O_WRONLY | O_CREAT, 0);
			if (fd >= 0)
				close(fd);
		}
	}
}

static void mount_all(void)
{
	char src[BUF];
	int i;

	for (i = 0; i < nentries; i++) {
		snprintf(src, sizeof(src), "%s%s", prefix, entries[i].path);
		if (mount(src, entries[i].path, "none", MS_BIND, NULL) != 0)
			logit(LOG_ERR, "finix-persist: %s -> %s: %s",
			       src, entries[i].path, strerror(errno));
	}
}

static void persist_up(void *arg);

static plugin_t plugin = {
	.name = "finix-persist",
	.hook[HOOK_BASEFS_UP] = { .cb = persist_up },
};

static void persist_up(void *arg)
{
	(void)arg;

	if (parse() < 0) {
		logit(LOG_WARNING, "finix-persist: cannot open " CONF);
	} else {
		create();
		mount_all();
	}
}

PLUGIN_INIT(finix_persist_init)
{
	plugin_register(&plugin);
}

PLUGIN_EXIT(finix_persist_exit)
{
	plugin_unregister(&plugin);
}
