# Dark Night

A dark navy-and-ash theme inspired by the night scenes of Elden Ring Nightreign. The background is navy, text is ash with moon-white highlights, and blue is the lead accent. Warm colours appear only in small spots: red for errors, amber and embers, leather browns, and a gold cursor. Strings are a quiet turquoise; the bright cyan is the brighter turquoise of a gemstone.

Most of what you see is navy, grey and white. Accents are kept to a few percent of the screen.

![Dark Night palette](assets/palette.svg)

<!-- Screenshots: put your own in assets/ and uncomment.
![Terminal](assets/terminal.png)
![Neovim](assets/neovim.png)
![Desktop](assets/desktop.png)
-->

## What's inside

| App | File |
|---|---|
| Neovim | `colors/`, `lua/` (this repository is the plugin) |
| Ghostty | `extras/ghostty/dark-night` |
| Starship | `extras/starship/dark-night.toml` |
| Noctalia shell v5 | `extras/noctalia/Dark_Night.json` |
| btop | `extras/btop/dark-night.theme` |
| cava | `extras/cava/dark-night` |
| Telegram Desktop | `extras/telegram-desktop/dark-night.tdesktop-theme` |
| Telegram Android | `extras/telegram-android/dark-night.attheme` |
| Umbriel (optional) | `extras/umbriel/nightreign.glsl` |

All colours live in `palette.json`, and every file above is generated from it.

## Neovim

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "Nerppy/dark-night",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false, -- true: leave the background to the terminal
    overrides = {},      -- { GroupName = { fg = "#rrggbb", bg = "#rrggbb", bold = true } }
  },
  config = function(_, opts)
    require("dark-night").setup(opts)
    vim.cmd.colorscheme("dark-night")
  end,
}
```

LazyVim:

```lua
{ "Nerppy/dark-night", lazy = true, opts = { transparent = true } },
{ "LazyVim/LazyVim", opts = { colorscheme = "dark-night" } },
```

Without a plugin manager, clone the repository into `~/.local/share/nvim/site/pack/themes/start/dark-night` and run `:colorscheme dark-night`. Setting `vim.g.dark_night_transparent = true` before `:colorscheme` also turns transparency on.

A lualine theme is included and is picked up by `theme = "auto"`.

Covers Treesitter captures, LSP semantic tokens, diagnostics, diff, completion and floating windows. Needs `termguicolors`.

## Ghostty

```sh
cp extras/ghostty/dark-night ~/.config/ghostty/themes/
```

Then add `theme = dark-night` to the Ghostty config and reload it (`ctrl+shift+,`).

## Starship

`extras/starship/dark-night.toml` is a complete config: the Catppuccin Powerline layout with Dark Night colours. It needs a Nerd Font.

```sh
cp extras/starship/dark-night.toml ~/.config/starship.toml
```

To keep your own layout, copy only the `[palettes.dark_night]` table into your config and set `palette = "dark_night"`.

## Noctalia shell (v5)

```sh
cp extras/noctalia/Dark_Night.json ~/.config/noctalia/palettes/
```

In `~/.config/noctalia/config.toml`:

```toml
[theme]
source = "custom"
custom_palette = "Dark_Night"
```

## btop

```sh
cp extras/btop/dark-night.theme ~/.config/btop/themes/
```

Then set `color_theme = "dark-night"` in `~/.config/btop/btop.conf`. Meters go from grey to blue to amber, and the empty part of a meter stays dark. If Noctalia's Btop template is on, turn it off: it replaces the theme with its own.

## cava

```sh
mkdir -p ~/.config/cava/themes
cp extras/cava/dark-night ~/.config/cava/themes/
```

Then set `theme = 'dark-night'` in the `[color]` section of `~/.config/cava/config` and reload cava (`pkill -USR1 -x cava`). Bars go from navy to dim blue, and only the peaks reach moon-white. If Noctalia's Cava template is on, turn it off.

## Telegram

- Desktop: send `dark-night.tdesktop-theme` to Saved Messages, click it, then apply.
- Android: send `dark-night.attheme` to Saved Messages, tap it, then apply.

## Umbriel backdrop shader (optional)

Darkens the centre of a translucent window and leaves the edges a little clearer, like the panels in Nightreign's UI.

Put `nightreign.glsl` next to `~/.config/umbriel/config.toml`, then add:

```toml
[effects.preset.nightreign]
kind = "backdrop"
shader = "nightreign.glsl"

[[window_rule]]
match.app_id = '^com\.mitchellh\.ghostty$'
backdrop_effect = "nightreign"
blur_ignore_alpha = 0.01
```

Set Ghostty's `background-opacity` low (around `0.15`); the shader supplies the tint. For the effect to show in screenshots, add `in_capture = true` under `[effects]`.

## Credits

- Inspired by the night palette of Elden Ring Nightreign (FromSoftware). This repository contains no game assets.
- The red pair `#c4746e` / `#e46876` comes from Kanagawa Dragon in [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim) (MIT).
- The Starship layout is based on the Catppuccin Powerline preset from [Starship](https://starship.rs) (ISC).

## License

[MIT](LICENSE)
