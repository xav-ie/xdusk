# `#packages.<system>.{nvim,vscode,default}` — the generated Neovim colorscheme
# plugin and VS Code theme extension, built from the shared palette.
{ inputs, ... }:
{
  perSystem =
    { pkgs, lib, ... }:
    let
      version = "0.1.0";
      palette = import (inputs.self + "/palette.nix");

      # Neovim colorscheme: the verbatim Lua plugin + a palette.lua generated
      # from palette.nix, so init.lua stays untouched.
      paletteLua = pkgs.writeText "palette.lua" (
        import (inputs.self + "/lib/to-lua.nix") { inherit lib palette; }
      );
      nvimSrc = pkgs.runCommand "xdusk-nvim-src" { } ''
        cp -r ${inputs.self + "/nvim"} $out
        chmod -R u+w $out
        cp ${paletteLua} $out/lua/xdusk/palette.lua
      '';
      nvim = pkgs.vimUtils.buildVimPlugin {
        pname = "xdusk";
        inherit version;
        src = nvimSrc;
      };

      # VS Code theme extension: the generated color-theme JSON packaged in the
      # layout home-manager's vscode module expects.
      themeJson = pkgs.writeText "xdusk-color-theme.json" (
        import (inputs.self + "/lib/vscode-theme.nix") { inherit lib palette; }
      );
      vscode =
        pkgs.runCommand "xdusk-vscode-theme-${version}"
          {
            passthru = {
              inherit version;
              vscodeExtPublisher = "xdusk";
              vscodeExtName = "xdusk";
              vscodeExtUniqueId = "xdusk.xdusk";
            };
          }
          ''
            ext="$out/share/vscode/extensions/xdusk.xdusk"
            mkdir -p "$ext/themes"
            cp ${themeJson} "$ext/themes/xdusk-color-theme.json"
            cp ${inputs.self + "/vscode/package.json"} "$ext/package.json"
          '';

      # herdr theme fragment: the generated `[theme.custom]` override block a
      # herdr config.toml can include verbatim (or a consumer can splice via
      # `xdusk.lib.herdrTheme`).
      herdr = pkgs.writeText "herdr-xdusk.toml" (
        import (inputs.self + "/lib/herdr-theme.nix") { inherit lib palette; }
      );
    in
    {
      packages = {
        inherit nvim vscode herdr;
        default = nvim;
      };
    };
}
