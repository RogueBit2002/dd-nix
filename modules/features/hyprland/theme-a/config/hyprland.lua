hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 4,

		border_size = 1,

		col = {
			active_border = "rgba(ffffffee)",
			inactive_border = "rgba(00000000)"
		},
	},

	decoration = {
		shadow = { enabled = false },

		blur = {
			enabled = true,
			size = 4,
			passes = 1
		}
	},

	animations = {
		enabled = true
	}
})

local curve = "easeOutExpo"
hl.curve(curve, { type = "bezier", points = { { 0.16, 1 }, { .3, 1 } } })

local speed = 3
hl.animation({ leaf = "windowsMove", enabled = true, speed = speed, bezier = curve })
hl.animation({ leaf = "global", enabled = false })
hl.animation({ leaf = "workspaces", enabled = true, speed = speed, bezier = curve, style = "slidevert" })
