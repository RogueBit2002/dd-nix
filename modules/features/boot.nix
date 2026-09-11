{ ... }: {
	flake.nixosModules.boot = { pkgs, lib, ... }: {

		boot = {
			kernelPackages = lib.mkForce pkgs.linuxPackages_7_1;
			
			loader.systemd-boot.enable = true;
			lodaer.efi.canTouchEfiVariables = true;
		};
	};
}
