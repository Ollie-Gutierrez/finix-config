{pkgs, ...}: {
  fonts = {
    packages = with pkgs; [
      (pkgs.callPackage ../pkgs/garamond-mono.nix { })
      noto-fonts

      nerd-fonts.symbols-only
      noto-fonts-monochrome-emoji
    ];

    fontconfig = {
      enable = true;

      defaultFonts = {
        emoji = [ "Noto Monochrome Emoji" ];
        monospace = [ "Garamond Mono" "Noto Serif" "Nerd Font Symbols Only" ];
        sansSerif = [ "Garamond Mono" "Noto Serif" "Nerd Font Symbols Only" ];
        serif = [ "Garamond Mono" "Noto Serif" "Nerd Font Symbols Only" ];
      };
    };
  };
}
