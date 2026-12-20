{ ... }: {
	flake.homeModules.fsel = { pkgs, lib, config, ... }: let
		format = pkgs.formats.toml { };
		cfg = config.programs.fsel;
	in {
		options.programs.fsel = {
			enable = lib.mkEnableOption "Enable fsel";

			package = lib.mkOption {
				type = lib.types.package;
				default = pkgs.fsel;
			};

			settings = lib.mkOption {
				type = format.type;
				default = { };
			};
		};

		config = lib.mkIf cfg.enable {
			home.packages = [ cfg.package ];

			xdg.configFile = lib.mkIf (cfg.settings != { }) {
				"fsel/config.toml".source = format.generate "fsel-config.toml" cfg.settings;
			};
		};
	};
}
