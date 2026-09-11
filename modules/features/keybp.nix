{ ... }: {
	flake.nixosModules.keybp = { config, options, lib }: let
		cfg = config.services.keybp;
	in {
		options.services.keybp = {
			enable = lib.mkEnableOption "Enable keyboard patches";

			ids = lib.mkOption {
				type = lib.types.listOf lib.types.str;
				default = [];
			};
		};

		config = lib.mkIf cfg.enable {
			services.keyd = {
				enable = true;

				
			};
		};
	};
}
