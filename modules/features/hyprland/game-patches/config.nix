{ ... }: {
	perSystem = { pkgs, ... }: {
		packages.hyprland-config-game-patches = pkgs.symlinkJoin {
			name = "hyprland-config-game-patches";
			paths = [ ./config ];
		};
	};
}
