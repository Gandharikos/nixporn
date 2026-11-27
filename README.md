# nixporn

A minimal Nix colorscheme module.

## Outputs

- `nixosModules.colorscheme`
- `homeModules.colorscheme`
- `darwinModules.colorscheme`
- `overlays.default`

## Packages

Upstream target sources are exposed through `overlays.default` as
`pkgs.nixporn.<colorscheme>.<target>`. Target sources are pinned in
`pkgs/<colorscheme>/sources.json`.

Update all palette and target pins, then regenerate normalized palettes with:

```console
python3 scripts/update-pins.py
python3 scripts/update-sources.py
```

## Options

- `nixporn.enable`
- `nixporn.colorscheme`
- `nixporn.wallpaper`
- `nixporn.avatar`
- `nixporn.palette`
- `nixporn.<target>.enable`
- `nixporn.colorschemes.<colorscheme>.targets.<target>`
- `nixporn.colorschemes.<colorscheme>.slug`
- `nixporn.colorschemes.<colorscheme>.palette`
- `nixporn.cursors.rose-pine.baseColor`
- `nixporn.cursors.rose-pine.outlineColor`

`nixporn.colorscheme` is an enum generated from `sources/*.json` and defaults to
`catppuccin`. When `nixporn.enable = true`, known target entries default to
enabled. Target values can still be overridden per target.

Target names are generated from directories in `modules/home-manager` and
`modules/nixos`. Each target directory has a `default.nix` that imports the other
`.nix` files in that target directory, so target-specific options can live there.
Catppuccin target support is provided by `catppuccin.nix` in each target
directory, but Catppuccin options stay under `nixporn.colorschemes.catppuccin`.

Each `nixporn.colorschemes.<colorscheme>` has its own options. For example,
Catppuccin has `flavor` and `accent`, Tokyo Night has `style`, and most other
colorschemes have `variant`. `targets` is generated from upstream target
metadata when that colorscheme provides it.

Everforest provides `mode` (`dark` or `light`) and `contrast` (`hard`, `medium`,
or `soft`) options. Its default is dark mode with medium contrast. Dedicated
Everforest ports are used for Bat, browser themes, cursors, Ghostty, GTK, Micro,
VS Code, and Yazi where available; palette-generated integrations cover the
remaining targets and unsupported upstream variants.

`nixporn.avatar` and `nixporn.wallpaper` are top-level resources. They are not
colorscheme-specific options.

Solarized Osaka's Starship prompt uses a two-line Powerline layout with the same
blue accents and background colors as its tmux status bar. Both dark and light
variants include user, directory, Git, development environment, and time segments.
Use a Nerd Font for the icons and separators. Set `nixporn.starship.enable = false`
to keep your own Starship layout.

Cursor integrations use dedicated upstream themes where available:

- Cyberdream and Solarized Osaka use palette-colored XCursor-Pro.
- Decay uses Phinger Cursors.
- Gruvbox uses palette-colored GoogleDot cursors.
- Kanagawa uses palette-colored Vimix cursors that follow the active variant.

The Kanagawa Vimix cursor body, outline, and status colors are generated from the active palette.
The generated XCursor-Pro and GoogleDot packages include matching XCursor and Hyprcursor themes. Their colors can also be changed with package overrides for
`baseColor`, `outlineColor`, and, for XCursor-Pro, `watchBackgroundColor`.

## Rex

In Home Manager, `nixporn.rex.enable` defaults to `nixporn.enable`. Set it to
`false` to skip the Rex theme. Rex uses the same theme file as Ghostty, even when
`nixporn.ghostty.enable = false`. The theme is linked at
`$XDG_CONFIG_HOME/rex/themes/nixporn-<slug>` (`~/.config` by default), without
changing Rex's `init.lua` or the app's preferences.

After applying Home Manager, import the file from **Settings → Themes → Import
Theme** in Rex. Re-import after changing the palette. For example, with
Catppuccin Mocha and Rex Remote Control enabled:

```console
rex -C <client> do client.theme.import path="${XDG_CONFIG_HOME:-$HOME/.config}/rex/themes/nixporn-catppuccin-mocha"
```

Use `rex client ls` to find the client label.

## Example

```nix
{
  imports = [ inputs.nixporn.homeModules.colorscheme ];

  nixporn = {
    enable = true;
    colorscheme = "catppuccin";

    kitty.enable = false;

    colorschemes.catppuccin = {
      flavor = "mocha";
      accent = "mauve";
    };
  };
}
```
