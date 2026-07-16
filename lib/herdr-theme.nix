# Generate the herdr `[theme.custom]` override block from palette.nix.
#
# herdr (the agent-aware terminal multiplexer) themes via a built-in base
# `name` plus an optional `[theme.custom]` table of 16 per-token overrides
# (catppuccin-style token names). It exposes no way to register a named custom
# theme, so we paint xdusk onto all 16 tokens; pair the emitted block with a
# dark base (e.g. `name = "rose-pine"`) as the fallback for any internal token
# herdr doesn't expose here.
#
# Emitted as a fragment (just `[theme.custom]`) rather than a whole config so
# the consumer keeps ownership of the rest of config.toml.
{ lib, palette }:
let
  # herdr token -> xdusk palette slot. Most are role matches; two notes:
  #   overlay0 is amber, not a dark violet — it colors muted chrome AND
  #     unfocused pane borders, so on the black base it needs real luminance.
  #   teal has no exact xdusk equivalent; base09 (cyan-blue) is the nearest.
  tokens = {
    accent = "base0D"; # primary violet accent
    panel_bg = "bg_editor"; # black base (ghostty XDark)
    surface0 = "bg_code"; # deep-plum raised surface
    surface1 = "bg_header"; # violet-plum raised surface
    surface_dim = "statusline_b"; # deep wine (active row / dim surface)
    overlay0 = "base08"; # amber — muted chrome + unfocused borders
    overlay1 = "border"; # lighter overlay
    text = "base05"; # default foreground
    subtext0 = "base03"; # muted mauve
    mauve = "base0D"; # violet
    green = "base0B"; # strings green
    yellow = "base0C"; # special yellow
    red = "base0F"; # coral
    blue = "base02"; # blue
    teal = "base09"; # cyan-blue (nearest teal)
    peach = "base08"; # amber (xdusk signature)
  };

  lines = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (herdr: slot: ''${herdr} = "${palette.${slot}}" # ${slot}'') tokens
  );
in
''
  # GENERATED from palette.nix by lib/herdr-theme.nix — do not edit by hand.
  # Edit palette.nix (the single source of truth shared with the Neovim and
  # VS Code outputs) and rebuild.
  #
  # xdusk for herdr: violet + amber accents over a deep-plum / black base. These
  # 16 per-token overrides layer on a dark base theme; set `[theme] name` to a
  # dark built-in (e.g. "rose-pine") as the fallback for tokens not listed here.
  [theme.custom]
  ${lines}
''
