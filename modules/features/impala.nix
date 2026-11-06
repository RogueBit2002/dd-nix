{ ... }: {
	flake.homeModules.impala = { pkgs, ... }: {
		home.packages = [ pkgs.impala ];
	};
}
