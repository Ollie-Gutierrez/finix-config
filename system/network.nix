{pkgs, ...}: {
  environment.systemPackages = [pkgs.impala];

  programs.resolvconf.enable = true;

  services.iwd = {
    enable = true;
    settings.General.AddressRandomization = "network";
  };
}
