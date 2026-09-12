{ self, inputs, ... }: {
	flake.homeModules.window-manager = {config, terminal, font-family, pkgs, lib, ... }: let
		system = pkgs.stdenv.hostPlatform.system;

		cliphist = self.packages.${system}.cliphist;
	in {
		imports = [
			self.homeModules.mtess
		];

		dconf.settings = {
			"org/gnome/desktop/interface" = {
    			color-scheme = "prefer-dark";
  			};
  		};

		programs.mtess = {
			enable = true;
			
			terminal = "${lib.getExe pkgs.app2unit} -- ${lib.getExe terminal}";
			launcher = "${lib.getExe pkgs.fuzzel} --launch-prefix='${lib.getExe pkgs.app2unit} --'";
			clipboard = "${lib.getExe config.services.cliphist.package} list | ${lib.getExe pkgs.fuzzel} --dmenu | ${lib.getExe cliphist} decode | ${lib.getExe' pkgs.wl-clipboard "wl-copy"}";
			inherit font-family;
		};

		xdg.portal.enable = true;
		home.packages = [
			pkgs.fuzzel
			#pkgs.kanshi
			pkgs.dconf # Required for gnome/gtk/dconf.settings
			pkgs.wl-clipboard
			cliphist
		];
	
			home.sessionVariables = {
				NIXOS_OZONE_WL = "1";
			};
	};
}
