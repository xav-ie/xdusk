# Generate the VS Code color theme JSON from palette.nix.
#
# VS Code's model differs from Neovim's, so this is a hand-authored mapping —
# but every color is a reference into the shared palette, so hues stay locked to
# the Neovim theme. Three layers, mirroring xdusk's init.lua:
#   colors               -> workbench chrome (editor, tabs, statusbar, terminal)
#   semanticTokenColors  -> LSP tokens (dominant when a language server is on,
#                           like Neovim's @lsp.type.* captures)
#   tokenColors          -> TextMate scopes (fallback / non-LSP grammars)
#
# base00 is transparent in Neovim; here the editor/terminal surfaces resolve to
# bg_editor (black) — the ghostty background that paints through base00 — while bg_code
# (deep plum) is reserved for raised chrome (popups, widgets), exactly as the
# statusline/popups use it in the Neovim theme.
{ lib, palette }:
let
  p = palette;
  # Translucent derivations for chrome that should tint, not cover.
  alpha = hex: a: hex + a;
in
builtins.toJSON {
  name = "xdusk";
  type = "dark";
  semanticHighlighting = true;

  # ---------------------------------------------------------------- workbench
  colors = {
    # Editor surface — black, matching ghostty (base00 shows through as black in
    # Neovim). Raised chrome below uses bg_code plum, as the statusline/popups do.
    "editor.background" = p.bg_editor;
    "editor.foreground" = p.base05;
    "editorLineNumber.foreground" = alpha p.base04 "77";
    "editorLineNumber.activeForeground" = p.base04;
    "editorCursor.foreground" = p.base05;
    "editor.selectionBackground" = p.selection_bg;
    "editor.selectionHighlightBackground" = alpha p.base01 "55";
    "editor.lineHighlightBackground" = alpha p.base01 "33";
    "editor.wordHighlightBackground" = alpha p.base01 "44";
    "editor.wordHighlightStrongBackground" = alpha p.base0D "44";
    "editor.findMatchBackground" = alpha p.base0A "88";
    "editor.findMatchHighlightBackground" = alpha p.base09 "55";
    "editorWhitespace.foreground" = alpha p.base03 "55";
    "editorIndentGuide.background1" = alpha p.base02 "44";
    "editorIndentGuide.activeBackground1" = alpha p.base04 "88";
    "editorRuler.foreground" = p.bg_code;
    "editorGutter.background" = p.bg_editor;

    # Bracket matching + rainbow (matches RainbowDelimiter* in init.lua)
    "editorBracketMatch.background" = alpha p.base0C "33";
    "editorBracketMatch.border" = p.base0C;
    "editorBracketHighlight.foreground1" = p.base0F;
    "editorBracketHighlight.foreground2" = p.base0C;
    "editorBracketHighlight.foreground3" = p.base09;
    "editorBracketHighlight.foreground4" = p.base08;
    "editorBracketHighlight.foreground5" = p.base0B;
    "editorBracketHighlight.foreground6" = p.base0D;
    "editorBracketHighlight.unexpectedBracket.foreground" = p.red;

    # Diagnostics (Diagnostic{Error,Warn,Info,Hint} hue split from init.lua)
    "editorError.foreground" = p.base08;
    "editorWarning.foreground" = p.base0E;
    "editorInfo.foreground" = p.base0D;
    "editorHint.foreground" = p.base0B;

    # Gutter / diff
    "editorGutter.addedBackground" = p.base0B;
    "editorGutter.modifiedBackground" = p.base0C;
    "editorGutter.deletedBackground" = p.base08;
    "diffEditor.insertedTextBackground" = alpha p.base0B "1f";
    "diffEditor.removedTextBackground" = alpha p.red "22";

    # Popups / widgets (Pmenu -> bg_code, PmenuSel -> statusline_b)
    "editorWidget.background" = p.bg_code;
    "editorWidget.border" = p.border;
    "editorHoverWidget.background" = p.bg_code;
    "editorHoverWidget.border" = p.border;
    "editorSuggestWidget.background" = p.bg_code;
    "editorSuggestWidget.border" = p.border;
    "editorSuggestWidget.foreground" = p.menu_fg;
    "editorSuggestWidget.selectedBackground" = p.statusline_b;
    "editorSuggestWidget.highlightForeground" = p.base08;

    # Ghost text (inline completions) — cursortab ghost-text feel
    "editorGhostText.foreground" = p.base03;
    "editorGhostText.background" = alpha p.ghost_text_bg "88";

    # Workbench chrome — black, blending into the editor surface. (The plum
    # bg_code base is kept only for raised popups/widgets below, so the window
    # reads as uniformly black while overlays still lift off it.)
    "editorGroupHeader.tabsBackground" = p.bg_editor;
    "editorGroup.border" = p.bg_header;
    "titleBar.activeBackground" = p.bg_editor;
    "titleBar.activeForeground" = p.base05;
    "titleBar.inactiveBackground" = p.bg_editor;
    "titleBar.inactiveForeground" = p.base03;
    "activityBar.background" = p.bg_editor;
    "activityBar.foreground" = p.base0D;
    "activityBar.inactiveForeground" = p.base03;
    "activityBar.activeBorder" = p.base0D;
    "activityBarBadge.background" = p.base0D;
    "activityBarBadge.foreground" = p.bg_code;
    "sideBar.background" = p.bg_editor;
    "sideBar.foreground" = p.base05;
    "sideBarTitle.foreground" = p.base04;
    "sideBarSectionHeader.background" = p.bg_editor;
    "sideBarSectionHeader.foreground" = p.base05;

    # Tabs — both active and inactive tabs sit on the black editor surface;
    # the active tab is distinguished by its top border and foreground, not a
    # background fill.
    "tab.activeBackground" = p.bg_editor;
    "tab.activeForeground" = p.base0B;
    "tab.inactiveBackground" = p.bg_editor;
    "tab.inactiveForeground" = p.base03;
    "tab.activeBorderTop" = p.base0D;
    "tab.border" = p.bg_editor;

    # Status bar (lualine c: amber fg on black chrome)
    "statusBar.background" = p.bg_editor;
    "statusBar.foreground" = p.base08;
    "statusBar.noFolderBackground" = p.bg_editor;
    "statusBar.debuggingBackground" = p.base0E;
    "statusBar.debuggingForeground" = p.bg_code;
    "statusBarItem.remoteBackground" = p.base0D;
    "statusBarItem.remoteForeground" = p.bg_code;

    # Lists / trees (selection matches PmenuSel: statusline_b deep wine)
    "list.activeSelectionBackground" = p.statusline_b;
    "list.activeSelectionForeground" = p.base05;
    "list.inactiveSelectionBackground" = alpha p.statusline_b "aa";
    "list.hoverBackground" = alpha p.base01 "33";
    "list.focusBackground" = p.statusline_b;
    "list.highlightForeground" = p.base08;
    "list.errorForeground" = p.base08;
    "list.warningForeground" = p.base0E;

    # Inputs / dropdowns / buttons
    "input.background" = p.menu_bg;
    "input.foreground" = p.base05;
    "input.border" = p.border;
    "input.placeholderForeground" = p.base03;
    "dropdown.background" = p.menu_bg;
    "dropdown.foreground" = p.base05;
    "dropdown.border" = p.border;
    "button.background" = p.base0D;
    "button.foreground" = p.bg_code;
    "button.hoverBackground" = p.accent_violet_bright;
    "badge.background" = p.base0D;
    "badge.foreground" = p.bg_code;
    "progressBar.background" = p.base0D;

    # Global accents
    "focusBorder" = p.base0D;
    "foreground" = p.base05;
    "selection.background" = p.selection_bg;
    "descriptionForeground" = p.base03;
    "errorForeground" = p.base08;
    "icon.foreground" = p.base04;
    "textLink.foreground" = p.base09;
    "textLink.activeForeground" = p.base0D;

    # Panel / terminal
    "panel.background" = p.bg_editor;
    "panel.border" = p.bg_header;
    "panelTitle.activeForeground" = p.base05;
    "panelTitle.inactiveForeground" = p.base03;
    "terminal.background" = p.bg_editor;
    "terminal.foreground" = p.base05;
    "terminalCursor.foreground" = p.base05;

    # Terminal ANSI palette (mirrors the terminal_color_0..15 table in init.lua)
    "terminal.ansiBlack" = p.bg_code;
    "terminal.ansiRed" = p.base08;
    "terminal.ansiGreen" = p.base0B;
    "terminal.ansiYellow" = p.base0A;
    "terminal.ansiBlue" = p.base0D;
    "terminal.ansiMagenta" = p.base0E;
    "terminal.ansiCyan" = p.base0C;
    "terminal.ansiWhite" = p.base05;
    "terminal.ansiBrightBlack" = p.base03;
    "terminal.ansiBrightRed" = p.base08;
    "terminal.ansiBrightGreen" = p.base0B;
    "terminal.ansiBrightYellow" = p.base0A;
    "terminal.ansiBrightBlue" = p.base0D;
    "terminal.ansiBrightMagenta" = p.base0E;
    "terminal.ansiBrightCyan" = p.base0C;
    "terminal.ansiBrightWhite" = p.base07;

    # Git decorations (SCM)
    "gitDecoration.addedResourceForeground" = p.base0B;
    "gitDecoration.modifiedResourceForeground" = p.base0C;
    "gitDecoration.deletedResourceForeground" = p.base08;
    "gitDecoration.untrackedResourceForeground" = p.base0B;
    "gitDecoration.ignoredResourceForeground" = p.base03;
    "gitDecoration.conflictingResourceForeground" = p.base0E;

    # Scrollbar / minimap
    "scrollbarSlider.background" = alpha p.base01 "55";
    "scrollbarSlider.hoverBackground" = alpha p.base01 "88";
    "scrollbarSlider.activeBackground" = alpha p.base0D "88";
    "minimap.findMatchHighlight" = p.base0A;
    "minimap.selectionHighlight" = p.selection_bg;

    # Breadcrumbs
    "breadcrumb.foreground" = p.base03;
    "breadcrumb.focusForeground" = p.base05;
    "breadcrumb.activeSelectionForeground" = p.base0D;
    "breadcrumbPicker.background" = p.bg_code;
  };

  # ------------------------------------------------------- LSP semantic tokens
  # Dominant layer when a language server is active — matches Neovim's
  # @lsp.type.* captures (which win over TextMate there too). Note TSType is
  # overridden to base09 (cyan-blue) in init.lua, so types read cyan here.
  semanticTokenColors = {
    variable = p.base08; # amber (TSVariable)
    "variable.readonly" = p.base09; # constants -> cyan-blue
    "variable.defaultLibrary" = {
      foreground = p.base08;
      italic = true;
    };
    parameter = p.base05; # default fg (TSParameter)
    property = p.base0C; # yellow (TSProperty override)
    "property.readonly" = p.base09;
    "function" = p.base0D; # violet
    "function.defaultLibrary" = {
      foreground = p.base0D;
      italic = true;
    };
    method = p.base0D;
    macro = p.base08; # TSFuncMacro
    keyword = p.base0E; # pink
    class = p.base09; # TSType override -> cyan-blue
    "class.defaultLibrary" = {
      foreground = p.base0A;
      italic = true;
    };
    struct = p.base09;
    enum = p.base09;
    interface = p.base09;
    type = p.base09;
    "type.defaultLibrary" = {
      foreground = p.base0A;
      italic = true;
    };
    typeParameter = p.base0A;
    enumMember = p.base09; # Constant
    namespace = p.base08; # TSNamespace
    decorator = p.base0D; # @lsp.type.decorator -> @function
    string = p.base0B;
    number = p.base0A; # TSNumber override -> burnt orange
    regexp = p.base0C;
    comment = {
      foreground = p.base03;
      italic = true;
    };
    operator = p.base0E;
  };

  # ------------------------------------------------------------ TextMate scopes
  tokenColors = [
    {
      scope = [
        "comment"
        "punctuation.definition.comment"
      ];
      settings = {
        foreground = p.base03;
        fontStyle = "italic";
      };
    }
    {
      scope = [ "string" ];
      settings.foreground = p.base0B;
    }
    {
      scope = [
        "constant.character.escape"
        "string.regexp"
        "punctuation.definition.template-expression"
      ];
      settings.foreground = p.base0C;
    }
    {
      scope = [ "constant.numeric" ];
      settings.foreground = p.base0A;
    }
    {
      scope = [
        "constant.language"
        "constant.language.boolean"
        "support.constant"
        "constant.other"
      ];
      settings.foreground = p.base09;
    }
    {
      scope = [
        "keyword"
        "keyword.control"
        "keyword.operator.expression"
        "storage.type"
        "storage.modifier"
      ];
      settings.foreground = p.base0E;
    }
    {
      scope = [ "keyword.operator" ];
      settings.foreground = p.base0E;
    }
    {
      scope = [
        "entity.name.function"
        "support.function"
        "meta.function-call.generic"
      ];
      settings.foreground = p.base0D;
    }
    {
      scope = [
        "entity.name.type"
        "entity.name.class"
        "entity.name.namespace"
        "support.type"
        "support.class"
      ];
      settings.foreground = p.base09;
    }
    {
      scope = [ "support.type.primitive" ];
      settings = {
        foreground = p.base0A;
        fontStyle = "italic";
      };
    }
    {
      scope = [ "variable" ];
      settings.foreground = p.base08;
    }
    {
      scope = [
        "variable.parameter"
        "meta.function.parameters"
      ];
      settings.foreground = p.base05;
    }
    {
      scope = [
        "variable.other.property"
        "support.variable.property"
        "meta.object-literal.key"
      ];
      settings.foreground = p.base0C;
    }
    {
      scope = [ "variable.language" ];
      settings = {
        foreground = p.base08;
        fontStyle = "italic";
      };
    }
    {
      scope = [ "entity.name.tag" ];
      settings.foreground = p.base08;
    }
    {
      scope = [
        "entity.other.attribute-name"
        "entity.other.attribute-name.class"
      ];
      settings.foreground = p.base0A;
    }
    {
      scope = [
        "punctuation.separator"
        "punctuation.terminator"
        "punctuation.definition.parameters"
        "meta.brace"
      ];
      settings.foreground = p.base0F;
    }
    {
      scope = [ "entity.name.function.decorator" ];
      settings.foreground = p.base0D;
    }
    {
      scope = [
        "markup.heading"
        "entity.name.section"
      ];
      settings = {
        foreground = p.base0D;
        fontStyle = "bold";
      };
    }
    {
      scope = [ "markup.bold" ];
      settings.fontStyle = "bold";
    }
    {
      scope = [ "markup.italic" ];
      settings.fontStyle = "italic";
    }
    {
      scope = [ "markup.inline.raw" ];
      settings.foreground = p.base09;
    }
    {
      scope = [
        "markup.list"
        "punctuation.definition.list.begin.markdown"
      ];
      settings.foreground = p.base0F;
    }
    {
      scope = [ "markup.underline.link" ];
      settings = {
        foreground = p.base09;
        fontStyle = "underline";
      };
    }
    {
      scope = [ "invalid" ];
      settings.foreground = p.base08;
    }
    {
      scope = [ "invalid.deprecated" ];
      settings = {
        foreground = p.base03;
        fontStyle = "strikethrough";
      };
    }
  ];
}
