{ self, ... }: {
	flake.homeModules.profile-graphical = { pkgs, lib, config, ... }: {
		imports = [
			self.homeModules.fsel
		];
		

		programs.fsel.enable = true;

		services.clipse = {
			enable = true;
		};
	
		home.packages = [
			pkgs.wl-clipboard # Needed by clipse
		];
		
		home.pointerCursor = {
			enable = true;
			name = "Bibata-Modern-Classic";
    		package = pkgs.bibata-cursors;
    		size = 20;
			
			gtk.enable = true;
		};
	};
}
