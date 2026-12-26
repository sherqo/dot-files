-- bindings/clipboard.lua

local desc = function(d) return { description = d } end
local rep  = function(d) return { repeating = true, description = d } end

-- Copy / Paste / Cut
-- code:NN is the physical key, so these also work in the Arabic layout
hl.bind("SUPER + C",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "Insert" }), desc("Universal copy"))
hl.bind("SUPER + V",       hl.dsp.send_shortcut({ mods = "SHIFT",      key = "Insert" }), desc("Universal paste"))
hl.bind("SUPER + X",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:53" }),      rep("Universal cut"))
hl.bind("SUPER + A",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:38" }),      rep("Select all"))
hl.bind("SUPER + Z",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:52" }),      rep("Undo"))
hl.bind("SUPER + SHIFT + Z", hl.dsp.send_shortcut({ mods = "CTRL+SHIFT", key = "code:52" }),    rep("Redo"))
hl.bind("SUPER + S",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:39" }),      rep("Save"))
hl.bind("SUPER + slash",   hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:61" }),  rep("Comment line"))
hl.bind("SUPER + O",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:32" }),      rep("Open"))
hl.bind("SUPER + N",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:57" }),      rep("New"))
hl.bind("SUPER + T",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:28" }),      rep("New tab"))
hl.bind("SUPER + P",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:33" }),      rep("Print"))
hl.bind("SUPER + R",       hl.dsp.send_shortcut({ mods = "CTRL",       key = "code:27" }),      rep("Refresh/Reload"))
hl.bind("SUPER + SHIFT + R", hl.dsp.send_shortcut({ mods = "CTRL+SHIFT", key = "code:27" }),    rep("Hard refresh"))

-- Clipboard manager
hl.bind("SUPER + ALT + V", hl.dsp.exec_cmd(
    [[p=$(clipvault list | tofi --width 700 --height 400); [ -n "$p" ] && printf %s "$p" | clipvault get | wl-copy]]
), desc("Clipboard manager"))
