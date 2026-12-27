---------------------------------------------
-------------------General-------------------
---------------------------------------------

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,

		border_size = 2,

		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "scrolling",
	},
})

---------------------------------------------
-----------------Decoration------------------
---------------------------------------------

hl.config({
	decoration = {
		rounding = 0,
		rounding_power = 1,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 2,
			vibrancy = 0.1696,
		},
	},
})

---------------------------------------------
-------------------Groups--------------------
---------------------------------------------

hl.config({
	group = {
		groupbar = {
			height = 6,
			font_size = 6,
			render_titles = false,
			indicator_height = 3,
			gaps_in = 0,
			gaps_out = 0,
			keep_upper_gap = false,
		},
	},
})
