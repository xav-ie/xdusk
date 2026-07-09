# Generate `lua/xdusk/palette.lua` from palette.nix.
#
# Emits a Lua module byte-compatible with what the (unchanged) init.lua expects:
# a table `p` with every named color as `p.<name> = "<hex>"` plus the `p.cterm`
# hex -> xterm-256 fallback map, returned at the end.
{ lib, palette }:
let
  colors = removeAttrs palette [ "cterm" ];

  # Lua-quote a value: strings become "…"; integers become bare numbers.
  luaVal = v: if lib.isInt v then toString v else ''"${v}"'';

  colorLines = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (name: hex: ''p.${name} = "${hex}"'') colors
  );

  ctermLines = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (key: val: ''["${key}"] = ${luaVal val},'') palette.cterm
  );
in
''
  -- GENERATED from palette.nix by lib/to-lua.nix — do not edit by hand.
  -- Edit palette.nix (the single source of truth shared with the VS Code theme)
  -- and rebuild.
  --
  -- xdusk — a vibrant dark colorscheme: violet + amber accents over a
  -- transparent (terminal-defined) base. Best in a truecolor terminal; a
  -- 256-color fallback is provided via `p.cterm`.

  local p = {}

  ${colorLines}

  p.cterm = {
  ${ctermLines}
  }

  return p
''
