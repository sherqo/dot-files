-- Learn how to configure Hyprland: https://wiki.hyprland.org/Configuring/
-- hyprland.lua — main entry point
-- Hyprland 0.55+ Lua config

require("envs")
require("monitors")
require("input")
require("looknfeel")
require("windows")
require("startup")
require("lockin")

-- Remember what each shortcut does by its description, so ~/bin/cmd-shortcuts can run it
actions = {}
local bind = hl.bind
hl.bind = function(keys, action, opts)
    actions[opts.description or opts.desc] = action
    return bind(keys, action, opts)
end

-- bindings
require("bindings/clipboard")
require("bindings/media")
require("bindings/tiling")
require("bindings/utilities")
