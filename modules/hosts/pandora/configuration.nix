{ self, inputs, withSystem, ... }: {
	flake.nixosConfigurations.pandora = inputs.nixpkgs.lib.nixosSystem {
		imports = [
			self.nixosModules.pandora
			self.nixosModules.pandora-hardware
		];
	};

	flake.nixosModules.pandora = { config, lib, pkgs, ... }: {
		imports = [
			inputs.impermanence.nixosModules.impermanence

			self.nixosModules.sops
			self.nixosModules.graphics-amd
			self.nixosModules.users

			self.nixosModules.compat
			self.nixosModules.boot
			self.nixosModules.pipewire
			self.nixosModules.essentials
		];

		networking.hostName = "pandora";
		networking.domain = "crowsnest.sh";
		
		nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system ({ pkgs, ... }: pkgs );
		nix.settings.experimental-features = [ "nix-command" "flakes" "pipe-operators" ];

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

		services.fwupd.enable = true;
	
		powerManagement.cpuFreqGovernor = "powersave";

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

		programs.steam.enable = true;

	};
}
