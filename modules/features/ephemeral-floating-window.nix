{ ... }: {
	perSystem = { pkgs, lib, config, ... }: {
		packages.efw-wrapper = pkgs.writeShellScriptBin "efw-wrapper" ''
exec $@
'';
	};
}
