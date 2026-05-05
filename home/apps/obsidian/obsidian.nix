{
  pkgs,
  username,
  theme,
  ...
}: let
  vaults = ["doc/vault"];
  inherit (theme) colors;
in {
  hjem.users.${username} = {
    packages = [pkgs.obsidian];
    files = builtins.listToAttrs (builtins.concatMap (vault: [
        {
          name = "${vault}/.obsidian/themes/theme.css";
          value.text = ''
            :root {
              --base00: #${colors.bg};
              --base01: #${colors.bg_alt};
              --base02: #${colors.bg};
              --base03: #${colors.fg_comments};
              --base04: #${colors.fg_dark};
              --base05: #${colors.fg};
              --base06: #${colors.fg_alt};
              --base07: #${colors.fg_light};
              --base08: #${colors.red};
              --base09: #${colors.orange};
              --base0A: #${colors.yellow};
              --base0B: #${colors.green};
              --base0C: #${colors.cyan};
              --base0D: #${colors.blue};
              --base0E: #${colors.magenta};
              --base0F: #${colors.brown};
            }

            /* Full theme CSS template */
            ${builtins.readFile ./obsidian-template.css}
          '';
        }

        {
          name = "${vault}/.obsidian/appearance.json";
          value.text = ''
            {
              "cssTheme": "theme"
            }
          '';
        }
      ])
      vaults);
  };
}
