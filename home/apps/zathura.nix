{
  pkgs,
  username,
  theme,
  ...
}: let
  inherit (theme) colors;
in {
  hjem.users.${username} = {
    packages = [pkgs.zathura];
    xdg = {
      config.files."zathura/zathurarc".text = ''
        # Base16 theme
        set default-bg                  "#${colors.bg}"
        set default-fg                  "#${colors.fg}"

        set statusbar-fg                "#${colors.fg_light}"
        set statusbar-bg                "#${colors.bg_alt}"

        set inputbar-bg                 "#${colors.bg}"
        set inputbar-fg                 "#${colors.fg}"

        set notification-bg             "#${colors.bg}"
        set notification-fg             "#${colors.fg}"

        set notification-error-bg       "#${colors.bg}"
        set notification-error-fg       "#${colors.red}"

        set notification-warning-bg     "#${colors.bg}"
        set notification-warning-fg     "#${colors.red}"

        set highlight-color             "#${colors.yellow}"
        set highlight-active-color      "#${colors.blue}"

        set completion-bg               "#${colors.bg_alt}"
        set completion-fg               "#${colors.blue}"

        set completion-highlight-fg     "#${colors.fg}"
        set completion-highlight-bg     "#${colors.blue}"

        set recolor-lightcolor          "#${colors.bg}"
        set recolor-darkcolor           "#${colors.fg_light}"

        set recolor                     "false"
        set recolor-keephue             "false"
      '';
      mime-apps.default-applications = {
        "application/pdf" = ["org.pwmt.zathura.desktop"];
        "application/epub+zip" = ["org.pwmt.zathura.desktop"];
        "application/x-fictionbook+xml" = ["org.pwmt.zathura.desktop"];
        "application/x-cbr" = ["org.pwmt.zathura.desktop"];
        "application/x-cbz" = ["org.pwmt.zathura.desktop"];
      };
    };
  };
}
