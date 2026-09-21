{ ... }: {
	flake.nixosModules.pipewire = { ... }: {
		
		# TODO: Add noise supression on input
		security.rtkit.enable = true;
		services.pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
		};
	};
}
