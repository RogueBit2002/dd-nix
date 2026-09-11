{ self, inputs, ... }: {
	flake.nixosConfigurations.minima = inputs.nixpkgs.lib.nixosSystem {
		modules = [
			self.nixosModules.minima-hardware
			self.nixosModules.common

			inputs.impermanence.nixosModules.impermanence
			self.nixosModules.home-manager

			self.nixosModules.sops
			self.nixosModules.nix
			self.nixosModules.graphics-intel
			self.nixosModules.users
			self.nixosModules.radio

			self.nixosModules.compat

			({ pkgs, lib, ... }: {
				system.stateVersion = "26.05";
	
				networking.hostName = "minima";
				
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

				home-manager.sharedModules = [
					self.homeModules.minima-base
				];

				home-manager.users.roguebit = { ... }: {
					imports = [
						self.homeModules.window-manager
						self.homeModules.graphical
						self.homeModules.wallpaper
					];
					
					home.packages = with pkgs; [
						impala
					];

					programs.wallpaper = {
						enable = true;
						image = self + /resources/wallpapers/windows-wave-black.png;
					};

					home.stateVersion = "26.05";
				};
			})
		];
	};
}
