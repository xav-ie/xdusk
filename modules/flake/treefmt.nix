# treefmt formatter config (`nix fmt` / `nix flake check`). The treefmt-nix
# flakeModule auto-wires `formatter.<system>` and `checks.<system>.treefmt`.
{ ... }:
{
  perSystem.treefmt = {
    projectRootFile = "flake.nix";

    programs = {
      nixfmt.enable = true; # *.nix
      stylua.enable = true; # *.lua
      prettier.enable = true; # *.json and friends
    };

    settings = {
      on-unmatched = "fatal";
      excludes = [
        "flake.lock"
      ];
    };
  };
}
