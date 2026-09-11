{ ... }: {
	flake.homeModules.wallpaper = { pkgs, config, options, lib, ... }: let
		cfg = config.programs.wallpaper;
	in {
		options.programs.wallpaper = {
			enable = lib.mkEnableOption "Enable simple wallpaper";

			image = lib.mkOption {
				type = lib.types.path;
			};
		};

		config = lib.mkIf cfg.enable {
			systemd.user.services.wayland-wallpaper = {
				Unit = {
					Description = "Wallpaper background service";
					BindsTo = [ "graphical-session.target" ];
					After = [ "graphical-session.target" ];
				};

				Service = {
					Type = "simple";
					ExecEnvironment = "XDG_SESSION_TYPE=wayland";
					ExecStart = "${lib.getExe pkgs.swaybg} --image ${cfg.image} --mode fill";
					Restart="on-failure";
				};

				Install = {
					WantedBy = [ "graphical-session.target" ];
				};
			};
		};
	};
}
