{ self, ... }: {
	flake.homeModules."roguebit@minima" = { ... }: {
		imports = [
			({ pkgs, ... }: {

				wayland.wallpaper = {
					enable = true;
					image = self + /resources/wallpapers/windows-wave-black.png;
				};
			})

			self.homeModules.graphical
			self.homeModules.window-manager
			self.homeModules.wallpaper
			self.homeModules.minima-base
		];

		services.clipbist = {
			enable = true;
			extraOptions = [
				"-db-path" "$XDG_RUNTIME_DIR/cliphist/db"
			];
		};
	};
}
