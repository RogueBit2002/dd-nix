{ self, inputs, ... }: {
	flake.nixosConfigurations.minima = inputs.nixpkgs.lib.nixosSystem {
		modules = [
			self.nixosModules.minima-hardware
			self.nixosModules.common

			inputs.impermanence.nixosModules.impermanence

			self.nixosModules.sops
			self.nixosModules.nix
			self.nixosModules.graphics-intel
			self.nixosModules.users
			self.nixosModules.radio

			self.nixosModules.compat

			({ pkgs, lib, ... }: {
				system.stateVersion = "26.05";
	
				networking.hostName = "minima";
				networking.domain = "crowsnest.sh";

				services.upower.enable = true;				
				services.fwupd.enable = true;

				powerManagement.cpuFreqGovernor = "powersave";

				environment.persistence."/persist" = {
					enable = true;

					directories = [
						"/var/lib"
						"/var/cache/tuigreet"
					];

					files = [
						"/etc/machine-id"
						"/etc/ssh/ssh_host_ed25519_key"
						"/etc/ssh/ssh_host_ed25519_key.pub"
					];
				};
				
				systemd.network.enable = true;
				networking.useNetworkd = true;
				networking.useDHCP = true;
			})
		];
	};

	flake.homeModules.minima-base = { pkgs, lib, ... }: {	
		
		services.kanshi.enable = true;
		
		services.kanshi.settings = [
			{
				output = {
					criteria = "eDP-1";
					scale = 1.6;
					mode = "2880x1920@120.00000";
				};
			}

			{
				profile = {
					name = "standalone";
					outputs = [
						{
							criteria = "eDP-1";
						}
					];
				};
			}
		];
	};

}
