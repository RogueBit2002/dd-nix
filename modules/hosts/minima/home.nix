{ ... }: {
	flake.homeModules.minima-base = { pkgs, lib, ... }: {	
		
		services.kanshi.enable = true;
		
		services.kanshi.settings = [
			{
				output = {
					criteria = "eDP-1";
					scale = 1.6;
					mode = "2880x1920@120.00000";
					#adaptiveSync = true;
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
