{ self, inputs, ... }: {
	flake.homeModules.minimal = { pkgs, lib, config, ... }: let
		system = pkgs.stdenv.hostPlatform.system;
	in {
		
		programs.ssh = {
			enable = true;
			enableDefaultConfig = false;
		};

		xdg.enable = true;
		xdg.userDirs = let
			docs = "${config.home.homeDirectory}/documents";
		in {
			enable = true;

			createDirectories = true;
			
			download = "${config.home.homeDirectory}/downloads";
			documents = docs;
			pictures = docs;
			videos = docs;
			music = docs;

			projects = "${config.home.homeDirectory}/projects";
			desktop = null;
			templates = null;
			publicShare = null;
		};
		
		programs.zoxide = {
			enable = true;

			enableBashIntegration = true;
			enableFishIntegration = true;
			enableNushellIntegration = true;
			enableZshIntegration = true;

			options = [
				"--cmd cd"
			];
		};

		programs.bash.enable = true;

		programs.tmux.enable = true;

		programs.neovim.enable = true;
		programs.neovim.package = self.packages.${system}.neovim;
		programs.neovim.defaultEditor = true;

		programs.yazi.enable = true;
		programs.yazi.enableBashIntegration = true;	
	};
}
