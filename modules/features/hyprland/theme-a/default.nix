{ ... }: {
	perSystem = { pkgs, ... }: {
		packages.hyprland-config-theme-a = pkgs.symlinkJoin {
			name = "hyprland-config-theme-a";
			paths = [ ./config ];
		};
	};
}
