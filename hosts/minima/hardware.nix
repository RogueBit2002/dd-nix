{ inputs, ... }: {
	flake.nixosModules.minima-hardware = { ... }: {
		imports = [
			inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3

			# For some reason I need to specifically add pkgs here???
			({ pkgs, ... }@args: let
				base = (import ./.hardware-configuration.nix) args;
			in base // {
				swapDevices = builtins.map 
					(dev: dev // { randomEncryption.enable = true; })
					base.swapDevices;
			})
		];

		fileSystems."/".options = [ "mode=755" ];
		fileSystems."/var/log".neededForBoot = true;
		fileSystems."/persist".neededForBoot = true;
	};
}
