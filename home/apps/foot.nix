{
  pkgs,
  username,
  theme,
  ...
}:
let
  inherit (theme) colors;
in
{
  hjem.users.${username} = {
    packages = [ pkgs.foot ];
    environment.sessionVariables.TERMINAL = "foot";
    xdg.config.files."foot/foot.ini".text = ''
      [main]
      font=monospace:size=16
      selection-target=clipboard

      [cursor]
      style=beam

      [mouse]
      hide-when-typing=yes

      [colors-dark]
      background=${colors.bg}
      foreground=${colors.fg}

      regular0=${colors.fg}
      regular1=${colors.red}
      regular2=${colors.green}
      regular3=${colors.yellow}
      regular4=${colors.blue}
      regular5=${colors.magenta}
      regular6=${colors.cyan}
      regular7=${colors.fg_light}

      bright0=${colors.fg_dark}
      bright1=${colors.red}
      bright2=${colors.green}
      bright3=${colors.yellow}
      bright4=${colors.blue}
      bright5=${colors.magenta}
      bright6=${colors.cyan}
      bright7=${colors.fg_light}
    '';
  };
}
