hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "genshin-fullscreen",
	match = {
		class = "^(steam_proton)$",
		title = "^(Genshin Impact)$",
	},
	tile = true,
	fullscreen = true,
})
