{ ... }: {
	flake.nixosModules.graphics-amd = { ... }: {	
		boot.initrd.kernelModules = [ "amdgpu" ];

		hardware.graphics = {
			enable = true;
			enable32Bit = true;
		};
	};

	flake.nixosModules.graphics-intel = { pkgs, ... }: {	
		boot.kernelParams = [ "i915.enable_guc=3" ];

		hardware.graphics = {
			enable = true;
			enable32Bit = true;

			extraPackages = with pkgs; [
				intel-media-driver
				vpl-gpu-rt
				intel-compute-runtime
			];
		};
	};

}
