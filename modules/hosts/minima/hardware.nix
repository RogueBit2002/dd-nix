{ inputs, ... }: {
	flake.nixosModules.minima-hardware = { lib, ... }: {
		imports = [
			inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3

			# For some reason I need to specifically add pkgs here???
			({ pkgs, ... }@args: let
				base = (import ./_hw-conf.nix) args;
			in base // {
				swapDevices = builtins.map 
					(dev: dev // { randomEncryption.enable = true; })
					base.swapDevices;
			})
		];

		fileSystems."/".options = [ "mode=755" ];
		fileSystems."/var/log".neededForBoot = true;
		fileSystems."/persist".neededForBoot = true;


		services.keyd = {
			enable = true;

			keyboards = {
				default = {
					ids = [ "0001:0001:09b4e68d" ];
					settings = {
						main = {
							"capslock" = "overload(control, esc)";
						};
					};
				};
			};
		};

		services.fprintd.enable = true;

	};
}
