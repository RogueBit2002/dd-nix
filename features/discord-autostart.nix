{ ... }: {
	flake.homeModules.discord-autostart = { config, pkgs, lib, ... }: {
		
		config = lib.mkIf config.programs.discord.enable {
			
			systemd.user.services.discord-autostart = {
				Unit = {
					Description = "Discord autostart";
					BindsTo = [ "graphical-session.target" ];
					After = [ "graphical-session.target" ];
				};

				Service = {
					Type = "simple";
					ExecEnvironment = "XDG_SESSION_TYPE=wayland";
					TimeoutStopSec = "2s"; # Fuck discord, sometimes it just hangs
					ExecStart = "${lib.getExe config.programs.discord.package} --start-minimized";
					Restart="on-failure";
				};

				Install = {
					WantedBy = [ "graphical-session.target" ];
				};
			};
		};
	};
}
