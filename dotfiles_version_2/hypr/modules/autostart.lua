-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    -- Keep Mako as the single notification daemon.
    hl.exec_once("mako")

    -- Preserve the wallpaper daemon and clipboard workflow from the local setup.
    hl.exec_cmd("awww-daemon")
    hl.exec_once("waybar")
    hl.exec_once("hypridle")
    hl.exec_once("systemctl --user start hyprpolkitagent")
    hl.exec_once("wl-paste --type text --watch cliphist store")
    hl.exec_once("wl-paste --type image --watch cliphist store")
end)
