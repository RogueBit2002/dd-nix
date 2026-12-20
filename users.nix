{ ... }: {
	flake.nixosModules.users = { config, ... }: {
		
		users.mutableUsers = false;

		# Not setting a password = root login disabled
		users.users.root = { };

		users.users.roguebit = {
			isNormalUser = true;
			extraGroups = [ "wheel" ];
			hashedPasswordFile = config.sops.secrets."roguebit/hashedPassword".path;
			uid = 1000;
		};

		# Simac
		users.users.simac = {
			enable = false;
			isNormalUser = true;
			hashedPasswordFile = config.sops.secrets."simac/hashedPassword".path;
			uid = 1010;
		};
	};
}
