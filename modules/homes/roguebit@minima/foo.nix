{ self, ... }: {
	flake.homeModules."roguebit@minima" = { pkgs, ... }: {
		imports = [
			self.homeModules.graphical
			self.homeModules.window-manager
			self.homeModules.wallpaper
		];
		
		wayland.wallpaper = {
			enable = true;
			image = self + /resources/wallpapers/windows-wave-black.png;
		};

		services.kanshi.enable = true;
		services.cliphist = {
			enable = true;
			extraOptions = [
				"-db-path" "$XDG_RUNTIME_DIR/cliphist/db"
			];
		};
	};
}
