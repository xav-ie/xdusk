# xdusk

A vibrant dark colorscheme — violet + amber accents over a deep-plum / black
base — generated for **Neovim**, **VS Code**, and **herdr** from one shared
palette, so they can never drift.

The single source of truth is [`palette.nix`](./palette.nix). Three generators
turn it into the tool-specific outputs:

| Path                                             | Generates                | Consumed by                                |
| ------------------------------------------------ | ------------------------ | ------------------------------------------ |
| [`lib/to-lua.nix`](./lib/to-lua.nix)             | `lua/xdusk/palette.lua`  | the Neovim colorscheme ([`nvim/`](./nvim)) |
| [`lib/vscode-theme.nix`](./lib/vscode-theme.nix) | `xdusk-color-theme.json` | the VS Code theme ([`vscode/`](./vscode))  |
| [`lib/herdr-theme.nix`](./lib/herdr-theme.nix)   | `[theme.custom]` TOML    | a [herdr](https://herdr.dev) `config.toml` |

The Neovim `init.lua` is hand-authored and stays untouched; only `palette.lua`
is generated and dropped in beside it at build time.

## Build

```sh
nix build .#nvim     # Neovim colorscheme plugin (also the default output)
nix build .#vscode   # VS Code theme extension
nix build .#herdr    # herdr [theme.custom] TOML fragment
```

The shared palette and generators are also exposed as flake `lib` outputs for
reuse without building a package:

```nix
inputs.xdusk.lib.palette              # the raw attrset
inputs.xdusk.lib.toLua pkgs.lib       # palette.lua source
inputs.xdusk.lib.vscodeTheme pkgs.lib # color-theme.json source
inputs.xdusk.lib.herdrTheme pkgs.lib  # herdr [theme.custom] TOML source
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

### herdr

[herdr](https://herdr.dev) themes via a base `name` plus a `[theme.custom]`
override table; xdusk paints all 16 exposed tokens. `nix build .#herdr` emits
the `[theme.custom]` block. Since herdr's `config.toml` has no include
mechanism, either paste the block in under a dark base, or splice it from Nix so
it can't drift:

```nix
# generate config.toml with the xdusk block appended to a rose-pine base
xdg.configFile."herdr/config.toml".text = ''
  [theme]
  name = "rose-pine"  # dark fallback for tokens xdusk doesn't override
''
+ inputs.xdusk.lib.herdrTheme pkgs.lib;
```

`overlay0` maps to amber (not a dark violet): it colors muted chrome _and_
unfocused pane borders, so on the black base it needs real luminance to stay
legible.

## Changing colors

Edit [`palette.nix`](./palette.nix) — every color the theme uses is named there
exactly once — and rebuild. All three outputs update together.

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
