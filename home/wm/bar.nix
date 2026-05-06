{ pkgs, username, theme, ... }:

let
  inherit (theme) colors;

  mojito-patched = pkgs.mojito.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or []) ++ [ ../../patches/mojito.patch ];
  });

  bar = pkgs.writeShellScriptBin "bar" ''
    get_screen_width() {
      ${pkgs.wayland-utils}/bin/wayland-info 2>/dev/null \
        | grep 'mode:.*current' \
        | head -n1 \
        | awk '{print $2}' \
        | awk -Fx '{print $1}'
    }

    gettemp() {
      ${pkgs.acpi}/bin/acpi -V | grep degree | head -n1 | awk '{print $4}' | sed 's/\..//'
    }

    getbat() {
      ${pkgs.acpi}/bin/acpi | head -n1 | grep -o '[0-9]\+%'
    }

    getclock() {
      date +"%H:%M"
    }

    getdate() {
      date +"%Y-%m-%d"
    }

    while true; do
      echo -e "%{c}$(getbat)  $(getclock)  |||||||||||||||||||||||||||||  $(getdate)"
      sleep 5
    done | ${mojito-patched}/bin/mojito -b -f "monospace:size=24" -B "#${colors.bg}" -F "#${colors.fg}" -g "$(get_screen_width)x30"
  '';
in
{
  hjem.users.${username}.packages = [
   bar
  ];
}
