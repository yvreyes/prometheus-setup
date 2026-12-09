# Prometheus — Dotfiles V2 (Iceberg)

Version 2 of my personal Arch Linux / Hyprland workstation configuration.

**Theme:** Iceberg  
**Direction:** minimal, cool-toned, keyboard-driven, performance-first.

## Design principles

- Keep the existing blue-toned wallpaper.
- Keep Waybar at the top.
- Prefer keyboard-driven workflows and simple layouts.
- Disable unnecessary blur, shadows, and animations.
- Use Iceberg colors consistently across Hyprland, Kitty, Rofi, and Mako.
- Preserve existing monitor, input, workspace, keybinding, and script behavior when migrating.

## Theme palette

| Role | Color |
|---|---|
| Background | `#161821` |
| Surface | `#1E2132` |
| Elevated surface | `#24283B` |
| Border | `#3B4252` |
| Foreground | `#C6C8D1` |
| Muted | `#6B7089` |
| Iceberg blue | `#84A0C6` |
| Light blue | `#A3B8EF` |
| Red | `#E27878` |

## Components

- **Hyprland:** modular Lua configuration; restrained decoration and no visual effects by default.
- **Waybar:** top-positioned compact status bar.
- **Kitty:** opaque Iceberg terminal.
- **Rofi:** centered application launcher with a floating search field.
- **Mako:** single notification daemon, Iceberg colors.
- **Hyprlock:** minimal clock and password prompt, retaining the user's wallpaper.
- **Neovim:** existing Neovim configuration remains independently managed; this version should match its Iceberg colors rather than replace it.

## Repository layout

```text
dotfiles_version_2/
├── README.md
├── hypr/
│   ├── modules/
│   │   └── decorations.lua
│   └── hyprlock.conf
├── kitty/
│   └── kitty.conf
├── mako/
│   └── config
├── rofi/
│   ├── config.rasi
│   └── iceberg.rasi
└── waybar/
    └── style.css
```

## Installation

These files are reference configurations, not a blind system installer.

1. Back up the matching files under `~/.config`.
2. Review each file and merge it with the existing working configuration.
3. Keep machine-specific settings (monitor names, wallpaper paths, keybindings, startup commands, and scripts) from the local setup.
4. Validate each component before restarting the session.

Do not overwrite the full Hyprland entry point with this directory. Integrate the decoration module into the existing modular Lua setup.

## Validation checklist

- [ ] Confirm Hyprland Lua module loads without errors.
- [ ] Confirm Waybar stays at the top and all modules resolve.
- [ ] Launch Rofi with `rofi -show drun`.
- [ ] Confirm Kitty uses the Iceberg palette.
- [ ] Confirm Mako is the only active notification daemon.
- [ ] Test lock and unlock before relying on Hyprlock.
- [ ] Verify wallpaper, monitor settings, keybindings, clipboard and screenshot scripts.
- [ ] Compare the result against the existing Neovim Iceberg theme.

## Notes

This is a versioned evolution of the Prometheus workstation. The original repository documentation and V1 remain unchanged on `main`. Machine-specific values should be reviewed before applying on another computer.
