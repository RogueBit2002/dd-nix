{ inputs, ... }: {
	imports = [
		inputs.home-manager.flakeModules.home-manager
	];
	
	perSystem = { system, ... }: {
		_module.args.pkgs = import inputs.nixpkgs {
			inherit system;
			config.allowUnfree = true;
			overlays = [
				(final: prev: {
					kitty = inputs.nixpkgs-unstable.legacyPackages.${system}.kitty;
				})
			];
		};
	};

	systems = [
		"x86_64-linux"
	];
}
