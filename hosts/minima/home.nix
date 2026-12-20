{ ... }: {
	flake.homeModules.host-minima = { pkgs, lib, ... }: {
		_module.args = {
			has-wifi = true;
			has-bluetooth = true;
		};

		services.kanshi.settings = [
			{
				output = {
					criteria = "eDP-1";
					scale = 1.5;
					mode = "2880x1920@120.00000";
				};
			}

			{
				profile = {
					name = "standalone";
					outputs = [
						{
							criteria = "eDP-1";
						}
					];
				};
			}
		];
	};
}
