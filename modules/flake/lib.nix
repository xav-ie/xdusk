# `#lib`: the shared palette + generators, exposed so consumers (or other tools)
# can reuse the single source of truth without rebuilding a package.
{ inputs, ... }:
let
  palette = import (inputs.self + "/palette.nix");
in
{
  flake.lib = {
    inherit palette;
    toLua = lib: import (inputs.self + "/lib/to-lua.nix") { inherit lib palette; };
    vscodeTheme = lib: import (inputs.self + "/lib/vscode-theme.nix") { inherit lib palette; };
    herdrTheme = lib: import (inputs.self + "/lib/herdr-theme.nix") { inherit lib palette; };
  };
}
