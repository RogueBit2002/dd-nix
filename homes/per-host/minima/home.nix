{ inputs, self, mkHomeFromNixos, ... }: {

	flake.homeConfigurations."roguebit@minima" = self.lib.mkHomeFromNixos 
		self.nixosConfigurations.minima 
		"roguebit"
		{
			modules = [ 
				self.homeModules."roguebit@minima"
			];
		};

	flake.homeModules."roguebit@minima" = { ... }: {
		home.stateVersion = "26.05";

		programs.home-manager.enable = true;

		imports = [ self.homeModules.host-minima ];
	};
}
