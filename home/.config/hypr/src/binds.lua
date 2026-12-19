-- https://github.com/fuku77

---------------------
---- KEYBINDINGS ----
---------------------

require("src.user")


-- See https://wiki.hypr.land/configuring/core/binds/ for more

-- 1. Panels
hl.bind(MainMod .. " + F1",     hl.dsp.exec_cmd("noctalia msg plugin kenn/keybind-cheatsheet:data all refresh && noctalia msg panel-toggle kenn/keybind-cheatsheet:cheatsheet"), { description = "show this cheatsheet" })
hl.bind(MainMod .. " + ESCAPE", hl.dsp.exec_cmd("noctalia msg panel-toggle session"),                                                                                            { description = "show power menu" })
hl.bind(MainMod .. "_L",        hl.dsp.exec_cmd(Menu),                                                                                                                           { description = "show application menu", release = true })
hl.bind(MainMod .. " + GRAVE",  hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"),                                                                                     { description = "toggle control center" })
-- hl.bind(MainMod .. " + M",
--     hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"),
--     { description = "exit hyprland" })

-- 2. Applications
hl.bind(MainMod .. " + RETURN", hl.dsp.exec_cmd(Terminal),    { description = "open terminal" })
hl.bind(MainMod .. " + E",      hl.dsp.exec_cmd(FileManager), { description = "open file manager" })

-- 3. Window Management
hl.bind(MainMod .. " + Q",         hl.dsp.window.close(),                   { description = "close active window" })
hl.bind(MainMod .. " + T",         hl.dsp.window.float({ action = "toggle" }), { description = "toggle floating window" })
hl.bind(MainMod .. " + P",         hl.dsp.window.pseudo(),                  { description = "toggle pseudo-tiling" })
hl.bind(MainMod .. " + J",         hl.dsp.layout("togglesplit"),            { description = "toggle split direction" }) -- dwindle only
hl.bind(MainMod .. " + mouse:272", hl.dsp.window.drag(),                    { description = "move window with mouse", mouse = true })
hl.bind(MainMod .. " + mouse:273", hl.dsp.window.resize(),                  { description = "resize window with mouse", mouse = true })

-- 4. Focus Navigation
hl.bind(MainMod .. " + left",  hl.dsp.focus({ direction = "left" }),  { description = "focus window left" })
hl.bind(MainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "focus window right" })
hl.bind(MainMod .. " + up",    hl.dsp.focus({ direction = "up" }),    { description = "focus window up" })
hl.bind(MainMod .. " + down",  hl.dsp.focus({ direction = "down" }),  { description = "focus window down" })

-- 5. Workspaces
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(MainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }),       { description = "switch to workspace " .. i })
end
for i = 1, 10 do -- we do this loop twice to make these look tidy in the cheatsheet
    local key = i % 10 -- 10 maps to key 0
    hl.bind(MainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "move window to workspace " .. i })
end

hl.bind(MainMod .. " + S",          hl.dsp.workspace.toggle_special("magic"),            { description = "toggle scratchpad workspace" })
hl.bind(MainMod .. " + SHIFT + S",  hl.dsp.window.move({ workspace = "special:magic" }), { description = "move window to scratchpad" })
hl.bind(MainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }),                 { description = "switch to next workspace" })
hl.bind(MainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }),                 { description = "switch to previous workspace" })

-- 6. Audio & Brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),  { description = "raise volume", locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),       { description = "lower volume", locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { description = "toggle audio mute", locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),    { description = "toggle microphone mute", locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                   { description = "increase brightness", locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                   { description = "decrease brightness", locked = true, repeating = true })

-- 7. Media Playback
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { description = "next track", locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { description = "play/pause media", locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { description = "play/pause media", locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { description = "previous track", locked = true })

-- 8. Screenshots
hl.bind("Print",               hl.dsp.exec_cmd("noctalia msg screenshot-region"),     { description = "screenshot selected region" })
hl.bind(MainMod .. " + Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"), { description = "screenshot full screen" })
-- hl.bind("Print", hl.dsp.exec_cmd('wl-copy < <(grim -g "$(slurp)" "~/Pictures/screenshots/screenshot_%Y%m%d_%H%M%S-region.png")'), { description = "screenshot selected region" })
-- hl.bind(MainMod .. " + Print", hl.dsp.exec_cmd('wl-copy < <(grim -g "$(slurp)" "~/Pictures/screenshots/screenshot_%Y%m%d_%H%M%S.png")'), { description = "screenshot full screen" })

-- new
hl.bind(MainMod .. " + M", hl.dsp.layout("swapwithmaster"))

hl.bind(MainMod .. " + SHIFT + left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(MainMod .. " + SHIFT + up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(MainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(MainMod .. " + SHIFT + down", hl.dsp.window.swap({ direction = "down" }))

local function resize_pct(dx, dy)
    local mon = hl.get_active_monitor()
    if not mon then return end
    hl.dispatch(hl.dsp.window.resize({
        x = math.floor(mon.width * dx),
        y = math.floor(mon.height * dy),
        relative = true,
    }))
end

local resizeStep = 0.025
hl.bind(MainMod .. " + CTRL + left",  function() resize_pct(-resizeStep, 0) end, { repeating = true })
hl.bind(MainMod .. " + CTRL + right", function() resize_pct(resizeStep, 0)  end, { repeating = true })
hl.bind(MainMod .. " + CTRL + up",    function() resize_pct(0, -resizeStep) end, { repeating = true })
hl.bind(MainMod .. " + CTRL + down",  function() resize_pct(0, resizeStep)  end, { repeating = true })


local function move_pct(dx, dy)
    local mon = hl.get_active_monitor()
    if not mon then return end
    hl.dispatch(hl.dsp.window.move({
        x = math.floor(mon.width * dx),
        y = math.floor(mon.height * dy),
        relative = true,
    }))
end

local moveStep = 0.025
hl.bind(MainMod .. " + ALT + left",  function() move_pct(-moveStep, 0) end, { repeating = true })
hl.bind(MainMod .. " + ALT + right", function() move_pct(moveStep, 0)  end, { repeating = true })
hl.bind(MainMod .. " + ALT + up",    function() move_pct(0, -moveStep) end, { repeating = true })
hl.bind(MainMod .. " + ALT + down",  function() move_pct(0, moveStep)  end, { repeating = true })



hl.bind(MainMod .. " + L", function()
    local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
    if not ws then return end
    local next_layout = ws.tiled_layout == "dwindle" and "master" or "dwindle"
    hl.workspace_rule({
        workspace = ws.id < 0 and ws.name or tostring(ws.id),
        layout = next_layout,
    })
end)

hl.bind(MainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

hl.bind(MainMod .. " + F", hl.dsp.window.fullscreen({action = "toggle", mode = "fullscreen"}))