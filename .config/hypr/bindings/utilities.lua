-- bindings/utilities.lua

local function d(desc) return { description = desc } end

-- ─── Terminal ──────────────────────────────────────────────────────────────
hl.bind("SUPER + Return", hl.dsp.exec_cmd("~/bin/cmd-terminal-here"), d("Terminal here (same dir)"))
-- Plain terminal in $HOME
hl.bind("SUPER + SHIFT + Return", hl.dsp.exec_cmd("alacritty"), d("Terminal"))

-- ─── App launcher ──────────────────────────────────────────────────────────
-- Toggle tofi launcher with web search support (kill if running, else launch)
hl.bind("SUPER + Space", hl.dsp.exec_cmd("~/bin/cmd-app-launcher"), d("Launch apps"))

-- ─── bro (personal assistant, ~/ac/web/bro) ───────────────────────────────
hl.bind("SUPER + B", hl.dsp.exec_cmd("~/bin/bro voice"), d("bro: talk (press again to send)"))
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("~/bin/bro ask"), d("bro: type a command"))
hl.bind("SUPER + CTRL + B", hl.dsp.exec_cmd("~/bin/bro stop"), d("bro: stop the ringing alarm"))
hl.bind("SUPER + CTRL + SHIFT + B", hl.dsp.exec_cmd("~/bin/bro snooze"), d("bro: snooze the alarm 10 min"))

-- ─── Aesthetics ────────────────────────────────────────────────────────────
hl.bind("SUPER + SHIFT + BackSpace", function()
    local handle = io.popen("hyprctl activewindow -j")
    local json = handle:read("*a")
    handle:close()
    -- Extract address field from JSON (no external dep needed for this)
    local addr = json:match('"address"%s*:%s*"(0x%x+)"')
    if addr then
        hl.exec_cmd('hyprctl dispatch setprop "address:' .. addr .. '" opaque toggle')
    end
end, d("Toggle window transparency"))

hl.bind("SUPER + ALT + B", function()
    local handle = io.popen("pgrep -x waybar")
    local result = handle:read("*a")
    handle:close()
    if result ~= "" then
        hl.exec_cmd("pkill waybar")
    else
        hl.exec_cmd("waybar")
    end
end, d("Toggle Waybar"))

hl.bind("SUPER + CTRL + BackSpace", function()
    hl.timer(function()
        hl.dispatch(hl.dsp.dpms({ action = "disable" }))
    end, { timeout = 300, type = "oneshot" })
end, { locked = true, description = "Turn all screens off" })

-- ─── Video wallpaper toggle ───────────────────────────────────────────────────
hl.bind("SUPER + CTRL + W", function()
    local handle = io.popen("pgrep -x mpvpaper")
    local result = handle:read("*a")
    handle:close()
    if result ~= "" then
        hl.exec_cmd("pkill mpvpaper")
    else
        hl.exec_cmd('mpvpaper DP-1 -o "no-audio loop" ~/media/img/wallpapers/vid/GOJO-VS-SUKUNA-WALLPAPEP1080p.mp4')
    end
end, d("Toggle live wallpaper"))

-- ─── Power / Lock ──────────────────────────────────────────────────────────
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("hyprlock"), d("Lock screen"))

-- ─── Notifications ─────────────────────────────────────────────────────────
hl.bind("SUPER + comma",         hl.dsp.exec_cmd("swaync-client --close-latest"),            d("Dismiss last notification"))
hl.bind("SUPER + SHIFT + comma", hl.dsp.exec_cmd("swaync-client --close-all"),               d("Dismiss all notifications"))
hl.bind("SUPER + CTRL + comma",  hl.dsp.exec_cmd("swaync-client --toggle-dnd"),              d("Toggle DnD notifications"))
hl.bind("SUPER + ALT + comma",   hl.dsp.exec_cmd("swaync-client --toggle-panel --skip-wait"), d("Toggle notification center"))

-- ─── Screenshots ───────────────────────────────────────────────────────────
hl.bind("Print",               hl.dsp.exec_cmd("~/bin/cmd-screenshot smart"),               d("Screenshot with editing"))
hl.bind("SUPER + CTRL + 1",    hl.dsp.exec_cmd("~/bin/cmd-screenshot smart --no-popup"), d("Screenshot (smart, no popup)"))
hl.bind("SUPER + CTRL + 2",    hl.dsp.exec_cmd("~/bin/cmd-screenshot full"),          d("Screenshot (full)"))
hl.bind("SUPER + CTRL + 3",    hl.dsp.exec_cmd("~/bin/cmd-screenshot ocr"),           d("Screenshot (OCR)"))
hl.bind("SUPER + CTRL + 4",    hl.dsp.exec_cmd("~/bin/cmd-screenshot smart"),         d("Screenshot (smart)"))
