{pkgs, username, ...}: {
  services = {
    mdevd.enable = true;
    dbus.enable = true;
    fwupd.enable = true;
    fstrim.enable = true;
    chrony.enable = true;
    openssh.enable = true;
    sysklogd.enable = true;
    earlyoom.enable = true;

    getty = {
      extraArgs = ["--autologin" "${username}"];
      package = pkgs.util-linux // {meta.mainProgram = "agetty";};
    };
  };
}
