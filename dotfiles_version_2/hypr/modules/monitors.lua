-- Machine-specific monitor configuration. Adjust output and mode for another machine.
hl.monitor({
    output = "DP-1",
    mode = "1920x1080@180",
    position = "0x0",
    scale = 1,
})
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-1", persistent = true })
end
