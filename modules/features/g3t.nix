{ inputs, ... }: {
	perSystem = { pkgs, lib, config, system, ... }: {
		packages.g3t = pkgs.callPackage 
			({
				lib,
				kitty,
				otter-launcher,
				lines,
				columns,
				writeShellApplication,
				...
			}: writeShellApplication {
				name = "g3t";

				runtimeInputs = [
					kitty
					otter-launcher
				];
				
				text = ''
					
				'';
			})
			{
				kitty = pkgs.kitty;
				otter-launcher = inputs.otter-launcher.packages.${system}.default;
				lines = 15;
				columns = 40;
			};
	};
}
