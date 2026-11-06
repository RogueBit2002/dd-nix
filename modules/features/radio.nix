{ ... }: {
	flake.nixosModules.radio = { pkgs, ... }: {

		hardware.bluetooth.enable = true;
		hardware.bluetooth.package = pkgs.bluez;

		networking.wireless.enable = false;
		networking.wireless.iwd = {
			enable = true;
			settings = {
				Network = {
					EnableIPv6 = true;
				};

				Settings = {
					AutoConnect = true;
				};
			};
		};

		environment.systemPackages = with pkgs; [
			# impala
		];
	};
}
