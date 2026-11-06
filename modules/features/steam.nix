{ ... }: {

	flake.homeModules.steam = { config, pkgs, lib, ... }: let
		cfg = config.programs.steam;
	in {
		
		options.programs.steam = {
			autostart = lib.mkEnableOption {
				description = "Automatically starts steam (if installed)";
			};

			binary = lib.mkOption {
				type = lib.types.nullOr lib.types.path;
				default = null;
			};
		};

		config = lib.mkIf cfg.autostart {
			systemd.user.services.steam-autostart = {
				Unit = {
					Description = "Steam autostart";
					BindsTo = [ "graphical-session.target" ];
					After = [ "graphical-session.target" ];
				};

				Service = {
					Type = "simple";
					ExecEnvironment = "XDG_SESSION_TYPE=wayland";
					ExecStart = pkgs.writeShellScript "steam-autostart" ''
exec ${if cfg.binary == null then "steam" else cfg.binary } -silent -nofriendui
					'';
					Restart="on-failure";
				};

				Install = {
					WantedBy = [ "graphical-session.target" ];
				};
			
			};
		};
	};
}	
