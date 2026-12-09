-- Prometheus / Iceberg
-- Performance-first decoration preset.
-- Integrate this into the existing Hyprland Lua configuration and
-- confirm the hl.config API against the installed Hyprland build.

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 6,
        border_size = 2,
        col = {
            active_border = { colors = {"rgba(84a0c6ff)"}, angle = 45 },
            inactive_border = "rgba(3b4252cc)",
        },
        resize_on_border = false,
        allow_tearing = false,
    },
    decoration = {
        rounding = 5,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = false },
        blur = { enabled = false },
    },
    animations = { enabled = false },
})
