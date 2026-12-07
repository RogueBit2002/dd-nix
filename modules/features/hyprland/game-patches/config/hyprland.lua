hl = hl
hl.window_rule({
	name = "steam-game-patches",
	match = { class = "^(steam_app_[0-9]+)$" },
	immediate = true,
	content = "game"
})
