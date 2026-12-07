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
					/*kitty = inputs.nixpkgs-unstable.legacyPackages.${system}.kitty.overrideAttrs (old: rec {
						version = "cff48b4e5d93d2fd0e7148eb6af62117cf770bb2";
						
						src = final.fetchFromGitHub {
							owner = "kovidgoyal";
							repo = "kitty";
							rev = "cff48b4e5d93d2fd0e7148eb6af62117cf770bb2";
							hash = "sha256-6/SxFVRB1W/TLi3F0U7BV5pdPwIPvsd2yKXwiNof4N8=";
						};

						goModules = (final.buildGo126Module {
      pname = "kitty-go-modules";
      inherit src version;
      vendorHash = "";
    }).goModules;




buildInputs = (old.buildInputs or []) ++ [
      final.fribidi
    ];

					});*/
				})
			];
		};
	};

	systems = [
		"x86_64-linux"
	];
}
