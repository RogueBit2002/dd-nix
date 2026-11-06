{ self, inputs, ... }: {
	flake.homeModules."roguebit@minima" = { pkgs, lib, ... }: {
		imports = [
			self.homeModules.graphical
			self.homeModules.window-manager
			self.homeModules.wallpaper
			self.homeModules.impala
			self.homeModules.discord-autostart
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

		programs.discord.enable = true;

		programs.steam.autostart = true;
		programs.opencode = {
			enable = true;
			package = inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.opencode;
		};
	};
}
