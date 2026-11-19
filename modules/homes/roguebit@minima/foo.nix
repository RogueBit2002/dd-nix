{ self, inputs, ... }: {
	flake.homeModules."roguebit@minima" = { config, pkgs, lib, ... }: {
		imports = [
			self.homeModules.graphical
			self.homeModules.window-manager
			self.homeModules.wallpaper
			self.homeModules.impala
			self.homeModules.discord-autostart
			self.homeModules.hyprland-lua-bundles
		];
		
		wayland.wallpaper = {
			enable = true;
			image = self + /resources/wallpapers/amir-zand-monolith-pit.png;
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

		programs.fuzzel.enable = true;

		wayland.windowManager.hyprland = let
			hypr-pkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
		in {
			enable = true;
			xwayland.enable = true;
			package = hypr-pkgs.hyprland;
			portalPackage = hypr-pkgs.xdg-desktop-portal-hyprland;
			
			lua-bundles = [
				self.packages.${pkgs.stdenv.hostPlatform.system}.hyprland-core-config
				(pkgs.writeTextFile {
					name = "bindings";
					destination = "/hyprland.lua";
					text = ''
hl.bind("SUPER + Return", hl.dsp.exec_cmd("${lib.getExe pkgs.app2unit} -- ${lib.getExe config.programs.kitty.package}"))
hl.bind("SUPER + R", hl.dsp.exec_cmd("${lib.getExe pkgs.app2unit} -- ${lib.getExe config.programs.fuzzel.package} --launch-prefix='${lib.getExe pkgs.app2unit} --'"))
					'';
				})
			];
		};

		home.packages = [ pkgs.uwsm ];
	};
}
