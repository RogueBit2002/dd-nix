{ ... }: {
	flake.nixosModules.virtualization = { pkgs, ... }: {
		environment.systemPackages = with pkgs; [
			qemu
		];
	};
}
