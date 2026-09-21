{ ... }: {
	flake.nixosModules.boot = { pkgs, lib, ... }: {

		boot = {
			kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
			
			loader.systemd-boot.enable = true;
			loader.efi.canTouchEfiVariables = true;
		};
	};
}
