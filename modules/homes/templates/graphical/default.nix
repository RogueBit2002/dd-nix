{ self, inputs, ... }: {
	flake.homeModules.graphical = { pkgs, lib, config, has-wifi ? false, has-bluetooth ? false, ... }: let
		system = pkgs.stdenv.hostPlatform.system;
	in {
	
		_module.args = {
			font-family = "0xProto";
			terminal = config.programs.foot.package;
		};

		imports = [
			self.homeModules.minimal
			inputs.otter-launcher.homeModules.default
		];


		fonts.fontconfig.enable = true;
		home.packages = with pkgs; [
			nerd-fonts._0xproto
			dconf # Required for gnome/gtk/dconf.settings
		];

		programs.foot = {
			enable = true;
			settings = {
				main = {
					font = "0xProto Nerd Font Mono:size=11";
				};

				colors-dark = {
					alpha = 0.9;
					background = "000000";
				};
			};
		};

		programs.kitty = {
			enable = true;

			font = {
				name = "0xProto Nerd Font Mono";
				size = 11;
			};

			settings = {
				bold_font = "auto";
				italic_font = "auto";
				bold_italic_font = "auto";
				background_opacity = 0.9;
				confirm_os_window_close = 0;
				auto_reload_config = -1;
				remember_window_size = false;
			};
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

		programs.otter-launcher = {
			enable = true;
			settings = {
				general = {
					empty_module = "app";
				};
				modules = [
					{
						prefix = "app";
						description = "Run fsel";
#						cmd = "${lib.getExe pkgs.fsel} --detach --uwsm";
cmd = pkgs.writeShellScript "" ''
${lib.getExe' config.programs.kitty.package "kitten"} @ resize-os-window --action os-panel --self --no-response --incremental lines=30 columns=50
exec ${lib.getExe pkgs.fsel} --detach --launch-prefix "xair -- "
'';
					}
					{
						prefix = "am";
						description = "Audio mixing";
						cmd = "${lib.getExe config.programs.wiremix.package}";
					}
					{
						prefix = "gg";
						description = "Online search";
						cmd = "xdg-open https://noai.duckduckgo.com/?q='{}'";
						with_argument = true;
						url_uncode = true;
						unbind_proc = true;
					}
				] ++ (lib.optional has-wifi {
						prefix = "wf";
						description = "Wifi manager";
						cmd = pkgs.writeShellScript "" ''
${lib.getExe' config.programs.kitty.package "kitten"} @ resize-os-window --action os-panel --self --no-response --incremental lines=30 columns=50
exec ${lib.getExe pkgs.impala}
						'';
				}) ++ (lib.optional has-bluetooth {
						prefix = "bt";
						description = "Bluetooth manager";
						cmd = lib.getExe pkgs.bluetui;
				});
			};
		};

		dconf.settings = {
			"org/gnome/desktop/interface" = {
    			color-scheme = "prefer-dark";
  			};
  		};

		# TODO: Impement portals
		xdg.portal.enable = false;
	
		home.sessionVariables = {
			NIXOS_OZONE_WL = "1";
		};

	};
}
