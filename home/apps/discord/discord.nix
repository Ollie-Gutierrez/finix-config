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
    packages = [ pkgs.equibop ];
    files = {
      ".config/equibop/themes/theme.css".text = ''
        /* Generated Discord CSS Theme via Hjem */
        :root {
            --base00: #${colors.bg}; /* Black / Background */
            --base01: #${colors.bg_alt}; /* Bright Black / Alt Background */
            --base02: #${colors.bg_selection}; /* Grey / Selection */
            --base03: #${colors.fg_comments}; /* Brighter Grey / Comments */
            --base04: #${colors.fg_dark}; /* Bright Grey */
            --base05: #${colors.fg}; /* White / Foreground */
            --base06: #${colors.fg_alt}; /* Brighter White / Alt Foreground */
            --base07: #${colors.fg_light}; /* Bright White / Light Foreground */
            --base08: #${colors.red}; /* Red */
            --base09: #${colors.orange}; /* Orange */
            --base0A: #${colors.yellow}; /* Yellow */
            --base0B: #${colors.green}; /* Green */
            --base0C: #${colors.cyan}; /* Cyan */
            --base0D: #${colors.blue}; /* Blue */
            --base0E: #${colors.magenta}; /* Purple / Magenta */
            --base0F: #${colors.brown}; /* Magenta / Brown */

            --primary-630: var(--base00); /* Autocomplete background */
            --primary-660: var(--base00); /* Search input background */
        }

        /* Full theme CSS template goes here */
        /* For brevity, you can paste your template content here as-is */
        ${builtins.readFile ./discord-template.css}
      '';
    };
  };
}
