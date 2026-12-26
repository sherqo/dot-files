-- Lockin: tells ~/bin/lockin when a window or workspace changes. The rules are there.
local state = os.getenv("HOME") .. "/.cache/lockin.json"

local function tell(what)
    local f = io.open(state) -- only during a session
    if f then
        f:close()
        hl.exec_cmd("~/bin/lockin " .. what)
    end
end

local function window(w)
    if w then tell("window " .. w.address) end
end

hl.on("workspace.active", function() tell("workspace") end)
hl.on("window.open", window)
hl.on("window.move_to_workspace", window)
