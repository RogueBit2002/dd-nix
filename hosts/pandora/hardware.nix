{ inputs, ... }: {
	flake.nixosModules.pandora-hardware = { ... }: {
		imports = [
			inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3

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
