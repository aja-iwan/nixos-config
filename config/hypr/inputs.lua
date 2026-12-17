---@diagnostic disable: undefined-global

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		repeat_delay = 300,
		repeat_rate = 30,
		follow_mouse = 1,
		sensitivity = 1.0,
		scroll_factor = 1.0,
		accel_profile = "flat",
		touchpad = {
			scroll_factor = 1.0,
			natural_scroll = true,
			tap_to_click = true,
		},
	},
	binds = {
		scroll_event_delay = 30,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.device({
	name = "syna2ba6:00-06cb:ce2c-touchpad",
	sensitivity = 0.3,
	accel_profile = "adaptive",
})
