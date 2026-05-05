{pkgs, ...}: {
  security.pam.environment = {
    NH_FLAKE.default = "/etc/nixos";
  };

  environment.systemPackages = with pkgs; [
    nh
    nixos-rebuild-ng
  ];

  services.nix-daemon = {
    enable = true;
    package = pkgs.lix;

    settings = {
      auto-optimise-store = true;
      warn-dirty = false;
      use-xdg-base-directories = true;

      experimental-features = [
        "flakes"
        "nix-command"
      ];
    };
  };
}
