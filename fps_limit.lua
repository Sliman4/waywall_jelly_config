local waywall = require("waywall")

local mangohud_config_dir = os.getenv("HOME") .. "/.config/MangoHud/"
local mangohud_config_path = mangohud_config_dir .. "minecraft.conf"

local detect_refresh_rate = function()
    local handle = io.popen("wayland-info -i wl_output")
    local outputs = handle:read("*a")
    handle:close()

    local highest = 0
    for refresh, flags in outputs:gmatch("refresh: ([%d.]+) Hz,%s*flags:([^\n]*)") do
        if flags:find("current") then
            highest = math.max(highest, math.floor(tonumber(refresh)))
        end
    end
    assert(highest > 0, "failed to detect refresh rate, is wayland-utils installed?")
    return highest
end

return function(menu_fps_limit)
    -- Only detected on startup: after that WAYLAND_DISPLAY is waywall itself,
    -- and running wayland-info during a config reload would freeze it.
    if not os.getenv("WAYWALL_REFRESH_RATE") then
        os.setenv("WAYWALL_REFRESH_RATE", tostring(detect_refresh_rate()))
    end
    local refresh_rate = tonumber(os.getenv("WAYWALL_REFRESH_RATE"))

    local current_fps_limit = nil
    local set_fps_limit = function(fps_limit)
        if fps_limit == current_fps_limit then return end
        local file = assert(io.open(mangohud_config_path, "w"))
        file:write("no_display\nfps_limit=" .. fps_limit .. "\n")
        file:close()
        current_fps_limit = fps_limit
    end

    os.execute("mkdir -p " .. mangohud_config_dir)
    set_fps_limit(refresh_rate)

    waywall.listen("state", function()
        local state = waywall.state()
        local cursor_unlocked = state.screen == "inworld" and state.inworld ~= "unpaused"
        set_fps_limit(cursor_unlocked and menu_fps_limit or refresh_rate)
    end)
end
