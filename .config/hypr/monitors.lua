-- # See https://wiki.hyprland.org/Configuring/Monitors/

hl.monitor({ output = "DP-1",  mode = "1920x1080@75.03",  position = "0x0",       scale = 1,    cm = "auto", disabled = false })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@74.97", position = "0x0",     scale = 1,    cm = "auto", disabled = false })
hl.monitor({ output = "eDP-1", mode = "1920x1080@120.00", position = "auto-left", scale = 1.25, cm = "auto", disabled = false })

-- Workspace-to-monitor assignment via workspace rules
-- Workspaces 1-6 live on the external screen, DP-1 or HDMI-A-1, whichever is plugged in
local function use_external(screen)
    for i = 1, 6 do
        local ws = tostring(i)
        hl.workspace_rule({ workspace = ws, monitor = screen, default = i == 1 })
        if hl.get_workspace(ws) then
            hl.dispatch(hl.dsp.workspace.move({ workspace = ws, monitor = screen }))
        end
    end
end
use_external(hl.get_monitor("HDMI-A-1") and "HDMI-A-1" or "DP-1")
hl.on("monitor.added", function(m)
    if m.name == "HDMI-A-1" or m.name == "DP-1" then
        use_external(m.name)
        if (tonumber(m.active_workspace.name) or 0) > 6 then m:set_workspace("1") end
    end
end)

hl.workspace_rule({ workspace = "7",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "8",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "9",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "10", monitor = "eDP-1" })
