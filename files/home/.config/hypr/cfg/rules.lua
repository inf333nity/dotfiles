---------------------------------------------
--------------------Steam--------------------
---------------------------------------------

hl.window_rule({
	name = "steam-popups",
	match = {
		initial_class = "^steam$",
		initial_title = "negative:^Steam$",
	},
	float = true,
})

---------------------------------------------
----------------Share picker-----------------
---------------------------------------------

hl.window_rule({
	name = "share-picker-float",
	match = {
		class = "hyprland-share-picker",
	},
	float = true,
	center = true,
	pin = true,
	size = { 600, 400 },
})

---------------------------------------------
------------------Maximize-------------------
---------------------------------------------

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

---------------------------------------------
------------------XWayland-------------------
---------------------------------------------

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

---------------------------------------------
----------------Hyprland Run-----------------
---------------------------------------------

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
