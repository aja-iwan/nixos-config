---@diagnostic disable: undefined-global

---------------------
---- KEYBINDINGS ----
---------------------

local terminal = "kitty"
local browser = "brave-origin"
local filemanager = "nautilus"
local mod = "SUPER"

hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + E", hl.dsp.exec_cmd(filemanager))
hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mod .. " + Space", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mod .. " + Delete", hl.dsp.exec_cmd("~/.config/rofi/powermenu.sh"))
hl.bind(mod .. " + A", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mod .. " + C", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd("awww img $(find ~/nixos/modules/wallpapers -type f | shuf -n 1)"))

hl.bind(mod .. " + ALT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mod .. " + ALT + M", hl.dsp.exec_cmd("hyprctl dispatch dpms off"))

hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 0 }))

local layouts = { "dwindle", "master", "scrolling" }
local currentLayoutIdx = 1

hl.bind(mod .. " + R", function()
	currentLayoutIdx = (currentLayoutIdx % #layouts) + 1
	local targetLayout = layouts[currentLayoutIdx]
	hl.config({
		general = {
			layout = targetLayout,
		},
	})
end)

hl.bind(mod .. " + T", function()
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
	mod .. " + Print",
	hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/Screenshots/screenshot-$(date +%y%m%d-%H%M%S).png')
)

-- FIXME ( AKAN DIHAPUS! )
hl.bind(mod .. " + ALT + R", hl.dsp.exec_cmd("pkill waybar; waybar &"))

hl.bind(mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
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
