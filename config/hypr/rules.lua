---@diagnostic disable: undefined-global

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

for i = 1, 3 do
	hl.workspace_rule({
		workspace = tostring(i),
		persistent = true,
	})
end

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

hl.layer_rule({
	match = { namespace = "qs-bar" },
	blur = true,
	ignore_alpha = 0.5,
})

hl.window_rule({
	name = "kitty-ws1",
	match = { class = "^(kitty)$" },
	workspace = "1",
})

hl.window_rule({
	name = "brave-ws2",
	match = { class = "^(brave-origin|brave-browser)$" },
	workspace = "2",
})

hl.window_rule({
	name = "nautilus-ws2",
	match = { class = "^(org\\.gnome\\.Nautilus)$" },
	workspace = "2",
})

hl.window_rule({
	name = "waydroid-ws3",
	match = { class = "^([Ww]aydroid.*)$" },
	workspace = "3",
})

hl.window_rule({
	name = "sober-ws3",
	match = { class = "^(org\\.vinegarhq\\.Sober)$" },
	workspace = "3",
})
