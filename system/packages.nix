{pkgs, ...}: {
  programs = {
    bash.enable = true;
    doas.enable = true;
  };

  environment.systemPackages = with pkgs; [
    git
    vis
    sbctl
  ];
}
