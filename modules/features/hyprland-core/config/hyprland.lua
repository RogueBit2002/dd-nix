hl = hl

mainMod = "SUPER"

hl.bind(mainMod .. " + CTRL + Backspace", hl.dsp.exec_cmd("uwsm stop"))

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
	general = {
		allow_tearing = true,

	},

	xwayland = {
		force_zero_scaling = true
	},

	misc = {
		disable_xdg_env_checks = true,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		disable_autoreload = true,
		force_default_wallpaper = true,
	},

	ecosystem = {
		no_update_news = true,
		no_donation_nag = true
	},

	cursor = {
		no_hardware_cursors = 2,
		no_break_fs_vrr = 2
	}
})


-- Input
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",
		follow_mouse = 2,
		sensitivity = 0,
		accel_profile = "flat",
		touchpad = {
			natural_scroll = true
		},

		repeat_rate = 35,
		repeat_delay = 400,
	}
})

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})


hl.bind(mainMod .. " + Q", hl.dsp.window.close())

--[[hl.window_rule({
	name = "steam-game-patches",
	match = { class = "^(steam_app_[0-9]+)$" },
	immediate = true,
	content = "game"
})]]

require("layout").setup({ modifier = mainMod, animation = { speed = 3, bezier = "easeOutExpo" } })
