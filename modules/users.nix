{ ... }: {
	flake.nixosModules.users = { config, ... }: {
		
		sops.secrets."roguebit/hashedPassword".neededForUsers = true;

		users.mutableUsers = false;

		# Not setting a password = root login disabled
		users.users.root = { };

		users.users.roguebit = {
			isNormalUser = true;
			extraGroups = [ "wheel" ];
			hashedPasswordFile = config.sops.secrets."roguebit/hashedPassword".path;
			uid = 1000;
		};
	};
}
