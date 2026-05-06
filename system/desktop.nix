{pkgs, ...}: {
  security.pam.environment = {
    VISUAL.default = "vis";
    EDITOR.default = "vis";
    SUDO_EDITOR.default = "vis";
    NIXOS_OZONE_WL.default = 1;
  };
}
