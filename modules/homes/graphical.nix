{ self, inputs, ... }: {
	flake.homeModules.graphical = { pkgs, lib, config, ... }: let
		system = pkgs.stdenv.hostPlatform.system;
	in {
		_module.args = {
			font-family = "0xProto";
			terminal = config.programs.kitty.package;
		};

		imports = [
			self.homeModules.minimal
		];


		fonts.fontconfig.enable = true;
		home.packages = with pkgs; [
			nerd-fonts._0xproto
		] ++ [
			self.packages.${system}.wiremix
		];


		programs.kitty.enable = true;
		# programs.kitty.package = self.packages.${system}.kitty; 
		

		programs.kitty.font = {
			name = "0xProto Nerd Font Mono";
			size = 11;
		};
		programs.kitty.settings = {
			bold_font = "auto";
			italic_font = "auto";
			bold_italic_font = "auto";
			background_opacity = 0.9;
			confirm_os_window_close = 0;
			auto_reload_config = -1;
			remember_window_size = false;
		};

		programs.librewolf = let
			
			textfox = inputs.textfox.packages.${pkgs.stdenv.hostPlatform.system}.default;
			
			textfox-config = pkgs.writeTextFile {
				name = "textfox-config";
				destination = "/chrome/config.css";
				text = ''
:root {
  --tf-display-nav-buttons: inline-flex; /* If the navigation buttons (back, forward) should be shown, none = hidden, flex = shown */
}
				'';
			};
			textfox' = pkgs.symlinkJoin {
				name = "textfox";
				paths = [ textfox textfox-config ];
			};
		in {
			enable = true;
			settings = {
				"webgl.disabled" = false;
				"privacy.resistFingerprinting" = false;
				"sidebar.visibility" = "always-show";
				"sidebar.verticalTabs" = true;
				"sidebar.verticalTabs.dragToPinPromo.dismissed" = true;
			};

			profiles."default" = {
				id = 0;
				isDefault = true;
				#userChrome = "@import url('file://${textfox'}/chrome/userChrome.css";
				#extraConfig = builtins.readFile "${textfox'}/user.js";

			};
		};
	};
}
