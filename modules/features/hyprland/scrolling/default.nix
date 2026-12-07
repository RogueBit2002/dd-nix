{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.hyprland-config-scrolling = pkgs.symlinkJoin {
			name = "hyprland-config-scrolling";
			paths = [ ./config ];
		};
	};
}
