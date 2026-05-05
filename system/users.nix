{config, pkgs, username, ...}: {
  users.users = {
    root.password = "!";

    ${username} = {
      isNormalUser = true;
      passwordFile = "/persist/passwords/${username}";

      extraGroups = [
        "input"
        "audio"
        "video"
        "tty"
        "wheel"
      ];
    };
  };

  security.pam.services.login.text = ''
    # Account management.
    account required pam_unix.so

    # Authentication management.
    auth optional pam_unix.so likeauth nullok
    auth sufficient pam_unix.so likeauth nullok try_first_pass
    auth required pam_deny.so

    # Password management.
    password sufficient pam_unix.so nullok yescrypt

    # Session management.
    session required pam_env.so conffile=/etc/security/pam_env.conf readenv=0
    session required pam_unix.so
    session required pam_loginuid.so
    session required ${config.security.pam.package}/lib/security/pam_lastlog.so silent
    session optional ${pkgs.pam_rundir}/lib/security/pam_rundir.so
  '';

  security.pam.services.sshd.text = ''
    # Account management.
    account required pam_unix.so

    # Authentication management.
    auth sufficient pam_unix.so likeauth try_first_pass
    auth required pam_deny.so

    # Password management.
    password sufficient pam_unix.so nullok yescrypt

    # Session management.
    session required pam_env.so conffile=/etc/security/pam_env.conf readenv=0
    session required pam_unix.so
    session optional ${pkgs.pam_rundir}/lib/security/pam_rundir.so
  '';
}
