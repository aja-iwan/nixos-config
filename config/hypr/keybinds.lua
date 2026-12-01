---@diagnostic disable: undefined-global

---------------------
---- KEYBINDINGS ----
---------------------

local terminal = "kitty"
local browser = "brave-origin"
local filemanager = "nautilus"
local MOD = "SUPER"

hl.bind(MOD .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(MOD .. " + E", hl.dsp.exec_cmd(filemanager))
hl.bind(MOD .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(MOD .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(MOD .. " + DELETE", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(MOD .. " + A", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(MOD .. " + C", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(MOD .. " + W", hl.dsp.exec_cmd("qs ipc call wallpaper next"))
hl.bind(MOD .. " + S", hl.dsp.exec_cmd("pkill quickshell || quickshell"))

hl.bind(MOD .. " + ALT + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind(MOD .. " + Q", hl.dsp.window.close())
hl.bind(MOD .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(MOD .. " + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(MOD .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 0 }))

local layouts = { "dwindle", "master", "scrolling" }
local currentLayoutIdx = 1

hl.bind(MOD .. " + R", function()
	currentLayoutIdx = (currentLayoutIdx % #layouts) + 1
	local targetLayout = layouts[currentLayoutIdx]
	hl.config({
		general = {
			layout = targetLayout,
		},
	})
end)

hl.bind(MOD .. " + D", function()
	local active = layouts[currentLayoutIdx]
	if active == "dwindle" then
		hl.dispatch(hl.dsp.layout("togglesplit"))
	elseif active == "master" then
		hl.dispatch(hl.dsp.layout("swapwithmaster"))
	elseif active == "scrolling" then
		hl.dispatch(hl.dsp.layout("center"))
	end
end)

hl.bind(
	MOD .. " + PRINT",
	hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/Screenshots/screenshot-$(date +%y%m%d-%H%M%S).png')
)

hl.bind(MOD .. " + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind(MOD .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind(MOD .. " + UP", hl.dsp.focus({ direction = "up" }))
hl.bind(MOD .. " + DOWN", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(MOD .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(MOD .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(MOD .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(MOD .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(MOD .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(MOD .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n5 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n5 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
