{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.hyprland-config-core = pkgs.symlinkJoin {
			name = "hyprland-config-core";
			paths = [ ./config ];
		};
	};
}
