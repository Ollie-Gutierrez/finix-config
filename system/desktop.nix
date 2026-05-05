{pkgs, ...}: {
  security.pam.environment = {
    VISUAL.default = "vis";
    EDITOR.default = "vis";
    SUDO_EDITOR.default = "vis";
    NIXOS_OZONE_WL.default = 1;
  };

  xdg.portal.portals = with pkgs; [
    lxqt.xdg-desktop-portal-lxqt
  ];
}
