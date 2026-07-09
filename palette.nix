# xdusk palette — the single source of truth.
#
# Every color the theme uses is named here exactly once. Both the Neovim
# colorscheme (via lib/to-lua.nix -> palette.lua) and the VS Code theme (via
# lib/vscode-theme.nix) are generated from this attrset, so the two editors can
# never drift.
#
# The 16 base slots follow the base16 convention; the named accents below cover
# the per-plugin tuning layered on top. `base00` is "NONE" (transparent /
# terminal-defined) in Neovim; the VS Code generator substitutes a concrete
# background (bg_editor) since VS Code has no transparent-terminal concept.
{
  # base16 slots ------------------------------------------------------------
  base00 = "NONE"; # background (transparent / terminal-defined)
  base01 = "#603090"; # darker bg: selections, current line, UI accent (violet)
  base02 = "#1060ee"; # selection background (blue)
  base03 = "#a090a0"; # comments, invisibles (muted mauve)
  base04 = "#a0a0ff"; # line numbers, fold column (periwinkle)
  base05 = "#e0e0e0"; # default foreground (light grey)
  base06 = "#00ff00"; # light foreground (green)
  base07 = "#a0a000"; # lightest foreground (olive)
  base08 = "#FFB20F"; # variables, tags, errors (amber)
  base09 = "#00a0f0"; # numbers, constants, booleans (cyan-blue)
  base0A = "#BE620A"; # types, classes (burnt orange)
  base0B = "#00E756"; # strings (green)
  base0C = "#FFD242"; # special, regex, escapes (yellow)
  base0D = "#9A5FEB"; # functions, methods, headings (violet) — primary accent
  base0E = "#ff3a8e"; # keywords, operators (pink)
  base0F = "#f06949"; # punctuation, delimiters (coral)

  # extended accents --------------------------------------------------------
  # base00 is transparent in Neovim, so the *real* editor background is whatever
  # the terminal paints. On nox that's ghostty's XDark theme: pure black
  # (background = #000000, opacity 1.0) under the animated water shader. VS Code
  # has no transparency, so its editor/terminal surfaces use this concrete
  # stand-in; bg_code below is only for raised chrome (statusline, popups),
  # exactly as in Neovim. Keep in sync with modules/home/ghostty/themes/XDark.sh.
  bg_editor = "#000000"; # the ghostty background that shows through base00

  bg_code = "#200020"; # inline literals / code-block background (deep plum)
  bg_header = "#200030"; # markdown heading background
  bullet = "#E07153"; # markdown list bullet (terracotta)

  menu_bg = "#282828"; # popup menu background
  menu_fg = "#ebdbb2"; # popup menu foreground
  menu_sel_bg = "#504945"; # popup menu selection background

  statusline_b = "#420f24"; # deep wine: lualine section b / selection bg
  ghost_text_bg = "#143a18"; # muted dark green: cursortab ghost-text bg
  deletion_bg = "#5a1a1a"; # dark red: cursortab deletion bg

  # Shared between both editors — kept named so Neovim and VS Code can't drift.
  selection_bg = "#38154f"; # visual/editor selection (violet-plum)
  accent_violet_bright = "#7e3aba"; # brighter violet: Neogit active row, VS Code button hover
  neogit_add_bg = "#0e2810"; # Neogit diff add row background (dark green)
  neogit_del_bg = "#3a1212"; # Neogit diff delete row background (dark red)

  border = "#a89984"; # floating window border
  diag_quote = "#61afef"; # quoted text inside diagnostic floats

  red = "#ff0000"; # hard red: deleted diff lines / inline removals
  delete_fg = "#ff4400"; # inline delete foreground (red-orange)
  white = "White"; # scrollbar thumb (Neovim named color)

  # Diagnostic virtual-text backgrounds (dark tints of each level's fg).
  diag_bg_error = "#3a1a00"; # dark amber tint  (pairs with base08)
  diag_bg_warn = "#3a0a1f"; # dark pink tint   (pairs with base0E)
  diag_bg_info = "#1f1234"; # dark violet tint (pairs with base0D)
  diag_bg_hint = "#2e2300"; # dark yellow tint (pairs with base0C)

  # 256-color fallback. Nearest xterm-256 index for each truecolor value, so
  # the Neovim theme degrades gracefully in terminals without truecolor.
  # base00 stays "NONE" to preserve transparency in 256-color mode too.
  cterm = {
    "NONE" = "NONE";
    "White" = 15;
    "#603090" = 60; # base01
    "#1060ee" = 27; # base02
    "#a090a0" = 247; # base03
    "#a0a0ff" = 147; # base04
    "#e0e0e0" = 254; # base05
    "#00ff00" = 46; # base06
    "#a0a000" = 142; # base07
    "#FFB20F" = 214; # base08
    "#00a0f0" = 39; # base09
    "#BE620A" = 130; # base0A
    "#00E756" = 41; # base0B
    "#FFD242" = 221; # base0C
    "#9A5FEB" = 98; # base0D
    "#ff3a8e" = 204; # base0E
    "#f06949" = 203; # base0F
    "#200020" = 233; # bg_code
    "#200030" = 234; # bg_header
    "#E07153" = 167; # bullet
    "#282828" = 235; # menu_bg
    "#ebdbb2" = 187; # menu_fg
    "#504945" = 239; # menu_sel_bg
    "#a89984" = 138; # border
    "#61afef" = 75; # diag_quote
    "#ff0000" = 196; # red
    "#ff4400" = 202; # delete_fg
  };
}
