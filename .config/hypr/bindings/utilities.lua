-- bindings/utilities.lua

local function d(desc) return { description = desc } end

-- ─── Terminal ──────────────────────────────────────────────────────────────
hl.bind("SUPER + Return", hl.dsp.exec_cmd("~/bin/cmd-terminal-here"), d("Terminal here (same dir)"))
-- Plain terminal in $HOME
hl.bind("SUPER + SHIFT + Return", hl.dsp.exec_cmd("alacritty"), d("Terminal"))

-- ─── App launcher ──────────────────────────────────────────────────────────
-- Toggle tofi launcher with web search support (kill if running, else launch)
hl.bind("SUPER + Space", hl.dsp.exec_cmd("~/bin/cmd-app-launcher"), d("Launch apps"))
hl.bind("SUPER + SHIFT + Space", hl.dsp.exec_cmd("~/bin/cmd-shortcuts"), d("Search the shortcuts"))

-- ─── bro (personal assistant, ~/ac/web/bro) ───────────────────────────────
hl.bind("SUPER + B", hl.dsp.exec_cmd("~/bin/bro voice"), d("bro: talk (press again to send)"))
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("~/bin/bro ask"), d("bro: type a command"))
hl.bind("SUPER + CTRL + B", hl.dsp.exec_cmd("~/bin/bro stop"), d("bro: stop the ringing alarm"))
hl.bind("SUPER + CTRL + SHIFT + B", hl.dsp.exec_cmd("~/bin/bro snooze"), d("bro: snooze the alarm 10 min"))

-- ─── Aesthetics ────────────────────────────────────────────────────────────
hl.bind("SUPER + SHIFT + BackSpace", hl.dsp.window.set_prop({ prop = "opaque", value = "toggle" }), d("Toggle window transparency"))

hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd("pkill -x waybar || waybar"), d("Toggle Waybar"))

hl.bind("SUPER + CTRL + BackSpace", function()
    hl.timer(function()
        hl.dispatch(hl.dsp.dpms({ action = "disable" }))
    end, { timeout = 300, type = "oneshot" })
end, { locked = true, description = "Turn all screens off" })

-- ─── Power / Lock ──────────────────────────────────────────────────────────
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("~/bin/cmd-lock"), d("Lock screen"))

-- ─── Notifications ─────────────────────────────────────────────────────────
hl.bind("SUPER + comma",         hl.dsp.exec_cmd("swaync-client --close-latest"),            d("Dismiss last notification"))
hl.bind("SUPER + SHIFT + comma", hl.dsp.exec_cmd("swaync-client --close-all"),               d("Dismiss all notifications"))
hl.bind("SUPER + CTRL + comma",  hl.dsp.exec_cmd("swaync-client --toggle-dnd"),              d("Toggle DnD notifications"))
hl.bind("SUPER + ALT + comma",   hl.dsp.exec_cmd("swaync-client --toggle-panel --skip-wait"), d("Toggle notification center"))
hl.bind("SUPER + period",        hl.dsp.exec_cmd("~/bin/lockin"),                            d("Lockin: start, or stop early"))
hl.bind("SUPER + SHIFT + period", hl.dsp.exec_cmd("~/bin/lockin note"),                      d("Lockin: notes"))

-- ─── Screenshots ───────────────────────────────────────────────────────────
hl.bind("Print",               hl.dsp.exec_cmd("~/bin/cmd-screenshot smart"),               d("Screenshot with editing"))
hl.bind("SUPER + CTRL + 1",    hl.dsp.exec_cmd("~/bin/cmd-screenshot smart --no-popup"), d("Screenshot (smart, no popup)"))
hl.bind("SUPER + CTRL + 2",    hl.dsp.exec_cmd("~/bin/cmd-screenshot full"),          d("Screenshot (full)"))
hl.bind("SUPER + CTRL + 3",    hl.dsp.exec_cmd("~/bin/cmd-screenshot ocr"),           d("Screenshot (OCR)"))
hl.bind("SUPER + CTRL + 4",    hl.dsp.exec_cmd("~/bin/cmd-screenshot smart"),         d("Screenshot (smart)"))
