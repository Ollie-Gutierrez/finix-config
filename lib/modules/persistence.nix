{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.environment.persistence;

  parseEntry = entry:
    let
      isFile = lib.hasPrefix "f:" entry;
      path = if isFile then lib.removePrefix "f:" entry else entry;
    in
    assert lib.asserts.assertMsg (path != "") "persistence entry has empty path: ${entry}";
    { type = if isFile then "f" else "d"; inherit path; };

  userHome = u:
    if config.users.users ? ${u} then config.users.users.${u}.home
    else "/home/${u}";

  sysEntries = map parseEntry cfg.entries;

  userEntries = lib.concatLists (lib.mapAttrsToList (username: entries:
    let home = userHome username;
    in map (entry: let p = parseEntry entry; in p // {
      path = "${home}/${p.path}";
      inherit username;
    }) entries
  ) cfg.users);

  homeEntries = lib.filter (x: x != null) (lib.mapAttrsToList (username: entries:
    if entries != [ ] then {
      type = "d";
      path = userHome username;
      mode = "0700";
      inherit username;
    } else null
  ) cfg.users);

  allEntries = homeEntries ++ sysEntries ++ userEntries;

  defaultMode = e: if e.type == "f" then "0644" else "0755";

  mkLine = e:
    let m = e.mode or (defaultMode e);
    in "${e.type} ${e.path} ${m}${lib.optionalString (e ? username) " ${e.username}"}";

  configText = lib.concatStringsSep "\n" ([ cfg.path ] ++ map mkLine allEntries);

  persistPlugin = pkgs.stdenv.mkDerivation {
    pname = "finix-persist";
    version = "0.2.0";
    dontUnpack = true;
    buildInputs = [ pkgs.finit pkgs.libite pkgs.libuev ];
    buildPhase = ''
      runHook preBuild
      mkdir -p $out/lib/finit/plugins
      $CC -shared -fPIC \
        -W -Wall -Wextra -Wno-unused-parameter -std=gnu99 \
        -D__FINIT__ \
        -I${pkgs.finit.dev}/include \
        -o $out/lib/finit/plugins/finix-persist.so \
        ${./persistence-plugin.c}
      runHook postBuild
    '';
    installPhase = ''
      runHook preInstall
      runHook postInstall
    '';
    meta = {
      description = "finit plugin for finix persistence bind-mounts";
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
    };
  };
in
{
  options.environment.persistence = lib.mkOption {
    type = lib.types.submodule {
      options = {
        path = lib.mkOption {
          type = lib.types.str;
          description = "Path to the persistent volume.";
        };
        entries = lib.mkOption {
          type = with lib.types; listOf str;
          default = [ ];
          description = ''
            Directories and files to persist via bind-mount.
            Prefix files with "f:" — everything else is a directory.
          '';
          example = lib.literalExpression ''
            [ "/var/log" "/etc/nixos" "f:/etc/machine-id" ]
          '';
        };
        users = lib.mkOption {
          type = with lib.types; attrsOf (listOf str);
          default = { };
          description = ''
            Per-user entries to persist. Paths are relative to the user's
            home directory. Prefix files with "f:".
          '';
          example = lib.literalExpression ''
            { alice = [ ".config" ".ssh" "f:.bash_history" ]; }
          '';
        };
      };
    };
    default = { };
    description = "Persistent volume to bind-mount into the tmpfs root.";
  };

  config = lib.mkIf (cfg ? path && cfg.path != "") {
    environment.etc."finix-persist.conf".text = configText;

    finit.extraPlugins = [ persistPlugin ];
  };
}
