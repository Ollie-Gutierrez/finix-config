{
  pkgs,
  theme,
  username,
  ...
}: let
  inherit (theme) colors;
in {
  hjem.users.${username} = {
    packages = [
      (pkgs.anki.withAddons [
        (pkgs.ankiAddons.recolor.withConfig
          {
            config = {
              version = {
                major = 3;
                minor = 1;
              };
              colors = {
                ACCENT_CARD = [
                  "Card mode"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--accent-card"
                ];
                ACCENT_DANGER = [
                  "Danger"
                  "#${colors.red}"
                  "#${colors.red}"
                  "--accent-danger"
                ];
                ACCENT_NOTE = [
                  "Note mode"
                  "#${colors.green}"
                  "#${colors.green}"
                  "--accent-note"
                ];
                BORDER = [
                  "Border"
                  "#${colors.fg_dark}"
                  "#${colors.fg_dark}"
                  "--border"
                ];
                BORDER_FOCUS = [
                  "Border (focused input)"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--border-focus"
                ];
                BORDER_STRONG = [
                  "Border (strong)"
                  "#${colors.fg_comments}"
                  "#${colors.fg_comments}"
                  "--border-strong"
                ];
                BORDER_SUBTLE = [
                  "Border (subtle)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--border-subtle"
                ];
                BUTTON_BG = [
                  "Button background"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--button-bg"
                ];
                BUTTON_DISABLED = [
                  "Button background (disabled)"
                  "#${colors.bg_alt}80"
                  "#${colors.bg_alt}80"
                  "--button-disabled"
                ];
                BUTTON_HOVER = [
                  "Button background (hover)"
                  "#${colors.bg_selection}"
                  "#${colors.bg_selection}"
                  [
                    "--button-gradient-start"
                    "--button-gradient-end"
                  ]
                ];
                BUTTON_HOVER_BORDER = [
                  "Button border (hover)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--button-hover-border"
                ];
                BUTTON_PRIMARY_BG = [
                  "Button Primary Bg"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--button-primary-bg"
                ];
                BUTTON_PRIMARY_DISABLED = [
                  "Button Primary Disabled"
                  "#${colors.blue}80"
                  "#${colors.blue}80"
                  "--button-primary-disabled"
                ];
                BUTTON_PRIMARY_GRADIENT_END = [
                  "Button Primary Gradient End"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--button-primary-gradient-end"
                ];
                BUTTON_PRIMARY_GRADIENT_START = [
                  "Button Primary Gradient Start"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--button-primary-gradient-start"
                ];
                CANVAS = [
                  "Background"
                  "#${colors.bg}"
                  "#${colors.bg}"
                  [
                    "--canvas"
                    "--bs-body-bg"
                  ]
                ];
                CANVAS_CODE = [
                  "Code editor background"
                  "#${colors.bg}"
                  "#${colors.bg}"
                  "--canvas-code"
                ];
                CANVAS_ELEVATED = [
                  "Background (elevated)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--canvas-elevated"
                ];
                CANVAS_GLASS = [
                  "Background (transparent text surface)"
                  "#${colors.bg_alt}66"
                  "#${colors.bg_alt}66"
                  "--canvas-glass"
                ];
                CANVAS_INSET = [
                  "Background (inset)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--canvas-inset"
                ];
                CANVAS_OVERLAY = [
                  "Background (menu & tooltip)"
                  "#${colors.bg_selection}"
                  "#${colors.bg_selection}"
                  "--canvas-overlay"
                ];
                FG = [
                  "Text"
                  "#${colors.fg}"
                  "#${colors.fg}"
                  [
                    "--fg"
                    "--bs-body-color"
                  ]
                ];
                FG_DISABLED = [
                  "Text (disabled)"
                  "#${colors.fg_comments}"
                  "#${colors.fg_comments}"
                  "--fg-disabled"
                ];
                FG_FAINT = [
                  "Text (faint)"
                  "#${colors.fg_dark}"
                  "#${colors.fg_dark}"
                  "--fg-faint"
                ];
                FG_LINK = [
                  "Text (link)"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--fg-link"
                ];
                FG_SUBTLE = [
                  "Text (subtle)"
                  "#${colors.fg_comments}"
                  "#${colors.fg_comments}"
                  "--fg-subtle"
                ];

                FLAG_1 = [
                  "Flag 1"
                  "#${colors.red}"
                  "#${colors.red}"
                  "--flag-1"
                ];
                FLAG_2 = [
                  "Flag 2"
                  "#${colors.orange}"
                  "#${colors.orange}"
                  "--flag-2"
                ];
                FLAG_3 = [
                  "Flag 3"
                  "#${colors.yellow}"
                  "#${colors.yellow}"
                  "--flag-3"
                ];
                FLAG_4 = [
                  "Flag 4"
                  "#${colors.green}"
                  "#${colors.green}"
                  "--flag-4"
                ];
                FLAG_5 = [
                  "Flag 5"
                  "#${colors.cyan}"
                  "#${colors.cyan}"
                  "--flag-5"
                ];
                FLAG_6 = [
                  "Flag 6"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--flag-6"
                ];
                FLAG_7 = [
                  "Flag 7"
                  "#${colors.magenta}"
                  "#${colors.magenta}"
                  "--flag-7"
                ];

                HIGHLIGHT_BG = [
                  "Highlight background"
                  "#${colors.bg_selection}80"
                  "#${colors.bg_selection}80"
                  "--highlight-bg"
                ];
                HIGHLIGHT_FG = [
                  "Highlight text"
                  "#${colors.fg}"
                  "#${colors.fg}"
                  "--highlight-fg"
                ];
                SCROLLBAR_BG = [
                  "Scrollbar background"
                  "#${colors.fg_comments}"
                  "#${colors.fg_comments}"
                  "--scrollbar-bg"
                ];
                SCROLLBAR_BG_ACTIVE = [
                  "Scrollbar background (active)"
                  "#${colors.fg_dark}"
                  "#${colors.fg_dark}"
                  "--scrollbar-bg-active"
                ];
                SCROLLBAR_BG_HOVER = [
                  "Scrollbar background (hover)"
                  "#${colors.bg_selection}"
                  "#${colors.bg_selection}"
                  "--scrollbar-bg-hover"
                ];
                SELECTED_BG = [
                  "Selected Bg"
                  "#${colors.bg_selection}"
                  "#${colors.bg_selection}"
                  "--selected-bg"
                ];
                SELECTED_FG = [
                  "Selected Fg"
                  "#${colors.fg}"
                  "#${colors.fg}"
                  "--selected-fg"
                ];
                SHADOW = [
                  "Shadow"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--shadow"
                ];
                SHADOW_FOCUS = [
                  "Shadow (focused input)"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--shadow-focus"
                ];
                SHADOW_INSET = [
                  "Shadow (inset)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--shadow-inset"
                ];
                SHADOW_SUBTLE = [
                  "Shadow (subtle)"
                  "#${colors.bg_alt}"
                  "#${colors.bg_alt}"
                  "--shadow-subtle"
                ];
                STATE_BURIED = [
                  "Buried"
                  "#${colors.orange}"
                  "#${colors.orange}"
                  "--state-buried"
                ];
                STATE_LEARN = [
                  "Learn"
                  "#${colors.red}"
                  "#${colors.red}"
                  "--state-learn"
                ];
                STATE_MARKED = [
                  "Marked"
                  "#${colors.magenta}"
                  "#${colors.magenta}"
                  "--state-marked"
                ];
                STATE_NEW = [
                  "New"
                  "#${colors.blue}"
                  "#${colors.blue}"
                  "--state-new"
                ];
                STATE_REVIEW = [
                  "Review"
                  "#${colors.green}"
                  "#${colors.green}"
                  "--state-review"
                ];
                STATE_SUSPENDED = [
                  "Suspended"
                  "#${colors.yellow}"
                  "#${colors.yellow}"
                  "--state-suspended"
                ];
              };
            };
          })
      ])
    ];
  };
}
