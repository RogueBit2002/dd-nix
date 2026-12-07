hl = hl
hl.config({
	general = {
		layout = "scrolling",
		-- Prevents wrapping focus around the screen when at the edge
		no_focus_fallback = true,
		resize_on_border = false
	},

	scrolling = {
		direction = "right",
		explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
		wrap_swapcol = false,
		wrap_focus = false,
	},

	binds = {
		window_direction_monitor_fallback = false
		-- Prevents moving focus to another monitor when at the edge
	}
})

hl.on("config.reloaded", function()
	local mainMod = MainMod or "SUPER"

	hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
	hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
	hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
	hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))

	hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
	hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
	hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
	hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

	hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
	hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
	hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
	hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))

	hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
	hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
	hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
	hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

	for i=1,5 do
		hl.bind(string.format("%s + %d", mainMod, i), hl.dsp.focus({ workspace = string.format("r~%d", i)}))
		hl.bind(string.format("%s + SHIFT + %d", mainMod, i), hl.dsp.window.move({ workspace = string.format("r~%d", i)}))
	end

	hl.bind(mainMod .. " + N", hl.dsp.layout("colresize +conf"))
	hl.bind(mainMod .. " + SHIFT + N", hl.dsp.layout("colresize -conf"))

	hl.bind(mainMod .. " + P", function()
		hl.dispatch(hl.dsp.window.float({ action = "disable" }))
		hl.dispatch(hl.dsp.layout("promote"))
	end)

	hl.bind(mainMod .. " + SHIFT + P", function()

		local window = hl.get_active_window();
		local floating = window and window.floating or false

		hl.dispatch(hl.dsp.window.float({ action = "disable" }))
		hl.dispatch(hl.dsp.layout("promote"))

		if not floating then hl.dispatch(hl.dsp.layout("swapcol l")) end
	end)

	hl.bind(mainMod .. " + comma", hl.dsp.layout("swapcol l"))
	hl.bind(mainMod .. " + period", hl.dsp.layout("swapcol r"))
	hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

	hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
	hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

end)
