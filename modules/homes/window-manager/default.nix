{ self, ... }: {
	flake.homeModules.window-manager = {config, terminal, font-family, pkgs, lib, ... }: {

		dconf.settings = {
			"org/gnome/desktop/interface" = {
    			color-scheme = "prefer-dark";
  			};
  		};

		#xdg.portal.enable = true;
		home.packages = [
			pkgs.dconf # Required for gnome/gtk/dconf.settings
		];
	
		home.sessionVariables = {
			NIXOS_OZONE_WL = "1";
		};
	};
}
