# Prometheus — Dotfiles V2 (Iceberg Edition)

V2 of my personal Arch Linux developer workstation. This branch preserves the actual configurations from my working machine and applies a consistent Iceberg visual system.

**Design:** minimal, cool-toned, keyboard-driven, performance-first.  
**Desktop:** Hyprland (Lua configuration), Waybar at the top, existing blue wallpaper, Dwindle tiling.  
**Editor:** Neovim with lazy.nvim and the Iceberg colorscheme.

## Principles

- Keep the desktop minimal and responsive.
- Disable unnecessary blur, shadows, and animations.
- Keep Waybar at the top and retain the existing wallpaper.
- Use Iceberg colors consistently across Hyprland, Kitty, Waybar, Rofi, Mako, and Neovim.
- Preserve machine-specific monitor, keybinding, startup, and script behavior.
- Keep the Neovim plugin lockfile so plugin revisions can be reproduced.

## Iceberg palette

| Role | Hex |
|---|---|
| Background | `#161821` |
| Surface | `#1E2132` |
| Hover | `#24283B` |
| Border | `#3B4252` |
| Foreground | `#C6C8D1` |
| Muted | `#6B7089` |
| Iceberg blue | `#84A0C6` |
| Light blue | `#A3B8EF` |
| Red | `#E27878` |

## Repository structure

```text
dotfiles_version_2/
├── README.md
├── hypr/
│   ├── hyprland.lua
│   ├── hypridle.conf
│   ├── hyprpaper.conf
│   ├── hyprlock.conf
│   ├── modules/
│   │   ├── monitors.lua
│   │   ├── env.lua
│   │   ├── layout.lua
│   │   ├── misc.lua
│   │   ├── input.lua
│   │   ├── windowrules.lua
│   │   ├── binds.lua
│   │   ├── autostart.lua
│   │   └── decorations.lua
│   └── scripts/
│       ├── clipboard.sh
│       ├── screenshot-full.sh
│       ├── screenshot-region.sh
│       └── screenshot-copy.sh
├── waybar/
│   └── scripts/
│       ├── config.jsonc
│       ├── style.css
│       ├── launch.sh
│       └── gpu.sh
├── kitty/kitty.conf
├── rofi/
│   ├── config.rasi
│   └── iceberg.rasi
├── mako/config
└── nvim/
    ├── init.lua
    ├── lazy-lock.json
    └── lua/
        ├── config/
        └── plugins/
```

## Neovim

The Neovim configuration is included as it exists in my working setup:

- **Plugin manager:** lazy.nvim
- **Colorscheme:** iceberg.vim
- **Navigation:** Telescope, Neo-tree
- **Syntax:** nvim-treesitter
- **LSP:** Mason, mason-lspconfig, nvim-lspconfig
- **Completion:** blink.cmp, LuaSnip, friendly-snippets
- **Git:** gitsigns, vim-fugitive
- **Statusline:** lualine
- **Editing:** nvim-autopairs, conform.nvim, nvim-lint
- **Other:** which-key, toggleterm, alpha-nvim, ascii.nvim

The `nvim/lazy-lock.json` file records the plugin revisions from the uploaded configuration. External language servers, formatters, linters, Treesitter parsers, and system packages are not bundled in this repository.

## Machine-specific settings

This is a personal workstation configuration, not a universal drop-in configuration.

Review these values before applying it on another machine:

- Monitor name and mode in `hypr/modules/monitors.lua` (currently DP-1, 1920x1080 at 180 Hz).
- Wallpaper path in `hypr/hyprpaper.conf` and `hypr/hyprlock.conf` (currently `/home/yuri/Pictures/Wallpapers/clods.png`).
- Application names and keybindings in `hypr/modules/binds.lua`.
- User-specific paths and executable availability in scripts.
- Waybar module dependencies such as NetworkManager applet, Blueman, pavucontrol, wlogout, and GPU sysfs telemetry.

The current autostart module launches Awww, while a Hyprpaper configuration is also present. Select and configure the wallpaper daemon you actually use before treating this as a clean-machine install. Do not start both wallpaper daemons unintentionally.

## Safe installation workflow

No universal installer is provided yet. Apply manually and test incrementally:

1. Back up the current `~/.config` directories.
2. Copy or merge one application configuration at a time.
3. Keep your local monitor, wallpaper, paths, and working keybindings.
4. Restore executable permissions on helper scripts with `chmod +x ~/.config/hypr/scripts/*.sh ~/.config/waybar/scripts/*.sh`.
5. Validate Hyprland Lua configuration before restarting the session.
6. Test Waybar, Rofi, Mako, Kitty, Hyprlock, and Neovim individually.
7. Keep a working TTY or recovery session available while testing compositor changes.

For Neovim, back up `~/.config/nvim`, then copy the V2 `nvim/` directory to `~/.config/nvim`. Launch Neovim and run `:Lazy sync`. Install the external language tools required by your LSP, formatter, and linter configurations separately.

## Validation checklist

- [ ] Hyprland Lua modules load without errors.
- [ ] Monitor mode and workspace placement are correct.
- [ ] Dwindle layout and keybindings still work.
- [ ] Wallpaper daemon is configured exactly once.
- [ ] Waybar launches from `waybar/scripts/launch.sh` and stays at the top.
- [ ] Rofi opens with the centered Iceberg launcher.
- [ ] Mako is the only notification daemon.
- [ ] Hyprlock locks and unlocks successfully.
- [ ] Kitty uses the Iceberg palette.
- [ ] Neovim loads all plugins from the lockfile.
- [ ] LSP, completion, formatting, linting, Treesitter, and Git features are tested.

## Versioning

The original V1 remains on `main`. This V2 work is isolated on the `dotfiles_version_2` branch until it has been reviewed and tested on the workstation.
