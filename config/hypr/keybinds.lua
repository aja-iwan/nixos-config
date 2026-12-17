---@diagnostic disable: undefined-global

---------------------
---- KEYBINDINGS ----
---------------------

local terminal = "kitty"
local browser = "brave-origin"
local filemanager = "nautilus"
local launcher = "rofi -show drun"
local clipboard = "cliphist list | rofi -dmenu -display-columns 2 -theme clipboard | cliphist decode | wl-copy"
local MOD = "SUPER"

hl.bind(MOD .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(MOD .. " + E", hl.dsp.exec_cmd(filemanager))
hl.bind(MOD .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(MOD .. " + SPACE", hl.dsp.exec_cmd(launcher))
hl.bind(MOD .. " + C", hl.dsp.exec_cmd(clipboard))
hl.bind(MOD .. " + A", hl.dsp.exec_cmd("hyprcenter"))
hl.bind(MOD .. " + W", hl.dsp.exec_cmd('awww img "$(find ~/nixos/wallpapers/ -type f | shuf -n 1)"'))
hl.bind(MOD .. " + R", hl.dsp.exec_cmd("pkill waybar || waybar"))

hl.bind("CTRL + ALT + DELETE", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd("hyprpower"))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind(MOD .. " + Q", hl.dsp.window.close())
hl.bind(MOD .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(MOD .. " + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(MOD .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 0 }))

hl.bind("PRINT", hl.dsp.exec_cmd("grim ~/Pictures/Screenshots/ss-$(date +%y%m%d-%H%M%S).png"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/Screenshots/ss-$(date +%y%m%d-%H%M%S).png'))

hl.bind(MOD .. " + UP", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })
hl.bind(MOD .. " + DOWN", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
hl.bind(MOD .. " + LEFT", hl.dsp.focus({ direction = "left" }), { repeating = true })
hl.bind(MOD .. " + RIGHT", hl.dsp.focus({ direction = "right" }), { repeating = true })

hl.bind(MOD .. " + SHIFT + UP", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(MOD .. " + SHIFT + DOWN", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(MOD .. " + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }))
hl.bind(MOD .. " + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }))

hl.bind(MOD .. " + K", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })
hl.bind(MOD .. " + J", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
hl.bind(MOD .. " + H", hl.dsp.focus({ direction = "left" }), { repeating = true })
hl.bind(MOD .. " + L", hl.dsp.focus({ direction = "right" }), { repeating = true })

hl.bind(MOD .. " + SHIFT + K", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(MOD .. " + SHIFT + J", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(MOD .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(MOD .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(MOD .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(MOD .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(MOD .. " + mouse_up", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(MOD .. " + mouse_down", hl.dsp.focus({ workspace = "r+1" }))
hl.bind(MOD .. " + SHIFT + mouse_up", hl.dsp.focus({ direction = "left" }))
hl.bind(MOD .. " + SHIFT + mouse_down", hl.dsp.focus({ direction = "right" }))

hl.bind(MOD .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(MOD .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("~/.config/scripts/osd.sh volume up"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("~/.config/scripts/osd.sh volume down"),
	{ locked = true, repeating = true }
)

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/scripts/osd.sh volume mute"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("~/.config/scripts/osd.sh mic mute"), { locked = true, repeating = true })

hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("~/.config/scripts/osd.sh brightness up"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("~/.config/scripts/osd.sh brightness down"),
	{ locked = true, repeating = true }
)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
