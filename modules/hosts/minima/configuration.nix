{ self, inputs, withSystem, ... }: {
	flake.nixosConfigurations.minima = inputs.nixpkgs.lib.nixosSystem {
		modules = [
			self.nixosModules.minima-hardware
			self.nixosModules.minima
		];
	};

	flake.nixosModules.minima = { config, lib, pkgs, ... }: {
		imports = [
			inputs.impermanence.nixosModules.impermanence

			self.nixosModules.sops
			self.nixosModules.graphics-intel
			self.nixosModules.users
			self.nixosModules.radio

			self.nixosModules.compat
			self.nixosModules.boot
			self.nixosModules.pipewire
			self.nixosModules.essentials
			self.nixosModules.virtualization
		];

		system.stateVersion = "26.05";

		networking.hostName = "minima";
		networking.domain = "crowsnest.sh";
		
		nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system ({ pkgs, ... }: pkgs );
		nix.settings.experimental-features = [ "nix-command" "flakes" "pipe-operators" ];

		services.fwupd.enable = true;

		services.upower.enable = true;	


		powerManagement.cpuFreqGovernor = "powersave";

		environment.persistence."/persist" = {
			enable = true;

			directories = [
				"/var/lib"
				"/var/cache/tuigreet"
			];

			files =  [
				"/etc/machine-id"
				"/etc/ssh/ssh_host_ed25519_key"
				"/etc/ssh/ssh_host_ed25519_key.pub"
			];
		};
				
		systemd.network.enable = true;
		networking.useNetworkd = true;
		networking.useDHCP = true;
			
		services.greetd = {
			enable = true;
			useTextGreeter = true;
			settings = {
				default_session = {
					command = "${lib.getExe pkgs.tuigreet} --remember --remember-user-session --time";
        			user = "greeter";
				};
			};
		};
		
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

		environment.systemPackages = with pkgs; [
			btop
		];
	};


	
}
