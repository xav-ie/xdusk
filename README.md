# xdusk

A vibrant dark colorscheme — violet + amber accents over a deep-plum / black
base — generated for **Neovim** and **VS Code** from one shared palette, so the
two editors can never drift.

The single source of truth is [`palette.nix`](./palette.nix). Two generators
turn it into the editor-specific outputs:

| Path                                             | Generates                | Consumed by                                |
| ------------------------------------------------ | ------------------------ | ------------------------------------------ |
| [`lib/to-lua.nix`](./lib/to-lua.nix)             | `lua/xdusk/palette.lua`  | the Neovim colorscheme ([`nvim/`](./nvim)) |
| [`lib/vscode-theme.nix`](./lib/vscode-theme.nix) | `xdusk-color-theme.json` | the VS Code theme ([`vscode/`](./vscode))  |

The Neovim `init.lua` is hand-authored and stays untouched; only `palette.lua`
is generated and dropped in beside it at build time.

## Build

```sh
nix build .#nvim     # Neovim colorscheme plugin (also the default output)
nix build .#vscode   # VS Code theme extension
```

The shared palette and generators are also exposed as flake `lib` outputs for
reuse without building a package:

```nix
inputs.xdusk.lib.palette              # the raw attrset
inputs.xdusk.lib.toLua pkgs.lib       # palette.lua source
inputs.xdusk.lib.vscodeTheme pkgs.lib # color-theme.json source
```

### Neovim

Add the flake as an input and use the generated plugin, then
`colorscheme xdusk`. For example, from a flake-based config:

```nix
inputs.xdusk.url = "github:xav-ie/xdusk";
# ...
environment.systemPackages = [ inputs.xdusk.packages.${pkgs.stdenv.hostPlatform.system}.nvim ];
```

Best in a truecolor terminal (`vim.o.termguicolors = true`); a 256-color
fallback is derived automatically from `p.cterm`.

### VS Code

`nix build .#vscode` produces an extension under
`share/vscode/extensions/xdusk.xdusk`. Point your VS Code extensions directory
at it (e.g. via home-manager's `programs.vscode`), then select **xdusk** from
the color-theme picker.

## Changing colors

Edit [`palette.nix`](./palette.nix) — every color the theme uses is named there
exactly once — and rebuild. Both editors update together.

## Palette notes

- The **16 base slots** follow the base16 convention; named accents cover the
  per-plugin tuning layered on top.
- `base00` is `NONE` (transparent) in Neovim so the terminal background shows
  through; VS Code has no transparency, so its editor surface uses `bg_editor`
  (black), with `bg_code` (deep plum) reserved for raised chrome.
- Diagnostic hues are deliberately unconventional: **errors are amber**
  (`base08`) and **warnings are pink** (`base0E`).

## Development

```sh
nix fmt          # format (nixfmt + stylua + prettier, via treefmt)
nix flake check  # formatting check + build all packages
```

## License

[MIT](./LICENSE) © Xavier Ruiz
