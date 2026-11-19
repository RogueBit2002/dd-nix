{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.hyprland-core-config = pkgs.symlinkJoin {
			name = "hyprland-core-config";
			paths = [ ./config ];
		};
	};
}
