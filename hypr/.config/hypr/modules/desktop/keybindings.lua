-------------------
--- MY PROGRAMS ---
-------------------

local terminal = "uwsm-app -- kitty"
local fileManager = "uwsm-app -- thunar"
local launcher = "uwsm-app -- rofi -show drun -run-command 'uwsm app -- {cmd}'"
local calc = "uwsm-app -- rofi -show calc -modi calc -no-show-match no-sort"
local browser = "uwsm-app -- firefox.desktop"
local swayncClient = "uwsm-app -- swaync -t -sw"
local nwgBar = "uwsm-app -- nwg-bar"

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local mainShift = "SUPER + SHIFT"
local mainShiftAlt = "SUPER + SHIFT + ALT"
local mainSpace = "SUPER + SPACE"
local mainAlt = "SUPER + ALT"
local mainCtrl = "SUPER + CTRL"

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainSpace, hl.dsp.exec_cmd(launcher))
hl.bind(mainShift .. " + SPACE", hl.dsp.exec_cmd(calc))
hl.bind(mainMod .. " + b", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd(swayncClient))
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd(nwgBar))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Window Group
hl.bind(mainMod .. " + S", hl.dsp.group.toggle())
hl.bind(mainShiftAlt .. " + left", hl.dsp.group.prev())
hl.bind(mainShiftAlt .. " + right", hl.dsp.group.next())
hl.bind(mainAlt .. " + left", hl.dsp.group.move_window({ forward = false }))
hl.bind(mainAlt .. " + right", hl.dsp.group.move_window({ forward = true }))

-- Move focus with mainMod + arrow keys
hl.bind(mainCtrl .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainCtrl .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move windows with mainShift + arrow keys
hl.bind(mainShift .. " + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainShift .. " + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainShift .. " + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainShift .. " + down",  hl.dsp.window.move({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainShift .. " + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("swayosd-client --brightness raise +5"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("swayosd-client --brightness lower -5"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("swayosd-client --playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("swayosd-client --playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("swayosd-client --playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("swayosd-client --playerctl previous"),   { locked = true })


