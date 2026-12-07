{ self, inputs, ... }: {
	flake.homeModules."roguebit@minima" = { config, pkgs, lib, ... }: let
		system = pkgs.stdenv.hostPlatform.system;
	in {
		imports = [
			self.homeModules.graphical
			self.homeModules.window-manager
			self.homeModules.wallpaper
			self.homeModules.impala
			self.homeModules.hyprland-lua-bundles

			inputs.otter-launcher.homeModules.default
		];
		
		wayland.wallpaper = {
			enable = true;
			image = self + /resources/wallpapers/amir-zand-monolith-pit.png;
		};

		services.kanshi.enable = true;
		services.cliphist = {
			enable = true;
			extraOptions = [
				"-db-path" "$XDG_RUNTIME_DIR/cliphist/db"
			];
		};

		#programs.discord.enable = true;
		programs.steam.autostart = true;

		programs.opencode = {
			enable = true;
			package = inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.opencode;
		};

		systemd.user.services."kitty-bar" = {
			Unit = {
				Description = "Kitty bar";
				BindsTo = [ "graphical-session.target" ];
				After = [ "graphical-session.target" ];
			};

			Service = {
				Type = "simple";
				ExecEnvironment = "XDG_SESSION_TYPE=wayland";
				ExecStart = "${lib.getExe' config.programs.kitty.package "kitten"} panel --edge left --layer top --columns 6 sleep infinity";
				Restart="on-failure";
			};

			Install.WantedBy = [ "graphical-session.target" ];

		};
		systemd.user.services."launcher-kitty-server" = {
			Unit = {
				Description = "Kitty launcher server";
				BindsTo = [ "graphical-session.target" ];
				After = [ "graphical-session.target" ];
			};

			Service = {
				Type = "simple";
				ExecEnvironment = "XDG_SESSION_TYPE=wayland";
				ExecStart = "${lib.getExe config.programs.kitty.package} --start-as hidden --listen-on unix:$XDG_RUNTIME_DIR/kitty-launcher.sock --override allow_remote_control=socket-only";
				Restart="on-failure";
			};

			Install.WantedBy = [ "graphical-session.target" ];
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
						cmd = "${lib.getExe pkgs.fsel} --detach --uwsm";
					}
					{
						prefix = "wf";
						description = "Wifi manager";
						cmd = "${lib.getExe pkgs.impala}";
					}
					{
						prefix = "am";
						description = "Audio mixing";
						cmd = "${lib.getExe self.packages.${system}.wiremix}";
					}
					{
						prefix = "gg";
						description = "Online search";
						cmd = "xdg-open https://noai.duckduckgo.com/?q='{}'";
						with_argument = true;
						url_uncode = true;
						unbind_proc = true;
					}
				];
			};
		};

		xdg.configFile."scroll/config".text = ''
set $mod Mod4

set $term ${lib.getExe config.programs.kitty.package}

set $menu ${lib.getExe' config.programs.kitty.package "kitten"} @ --to unix:$XDG_RUNTIME_DIR/kitty-launcher.sock launch --type os-panel --os-panel edge=center-sized --os-panel layer=top --os-panel grab-keyboard --os-panel lines=15 --os-panel columns=40 --os-panel focus-policy=exclusive ${lib.getExe config.programs.otter-launcher.package}

exec uwsm finalize SWAYSOCK I3SOCK XCURSOR_SIZE XCURSOR_THEME

bindsym --no-repeat $mod+Return exec ${lib.getExe pkgs.app2unit } -- $term
bindsym --no-repeat $mod+r exec $menu
bindsym --no-repeat $mod+q kill

bindsym --no-repeat $mod+h focus left
bindsym --no-repeat $mod+j focus down
bindsym --no-repeat $mod+k focus up
bindsym --no-repeat $mod+l focus right

bindsym --no-repeat $mod+left focus left
bindsym --no-repeat $mod+down focus down
bindsym --no-repeat $mod+up focus up
bindsym --no-repeat $mod+right focus right

bindsym --no-repeat $mod+Shift+h move left nomode
bindsym --no-repeat $mod+Shift+j move down nomode
bindsym --no-repeat $mod+Shift+k move up nomode
bindsym --no-repeat $mod+Shift+l move right nomode

bindsym --no-repeat $mod+Shift+left move left nomode
bindsym --no-repeat $mod+Shift+down move down nomode
bindsym --no-repeat $mod+Shift+up move up nomode
bindsym --no-repeat $mod+Shift+right move right nomode

bindsym --no-repeat $mod+y exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe pkgs.jq} -r '.[] | select(.focused) | .layout')" = "horizontal" ] && scrollmsg move left
bindsym --no-repeat $mod+Shift+y exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe pkgs.jq} -r '.[] | select(.focused) | .layout')" = "horizontal" ] && scrollmsg move right
bindsym --no-repeat $mod+u exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe pkgs.jq} -r '.[] | select(.focused) | .layout')" = "vertical" ] && scrollmsg move down
bindsym --no-repeat $mod+Shift+u exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe pkgs.jq} -r '.[] | select(.focused) | .layout')" = "vertical" ] && scrollmsg move up


bindsym --no-repeat $mod+n cycle_size h next
bindsym --no-repeat $mod+Shift+n cycle_size h prev

bindsym --no-repeat $mod+m cycle_size v next
bindsym --no-repeat $mod+Shift+m cycle_size v prev

bindsym --no-repeat $mod+f fullscreen

layout_default_width 0.5
layout_default_height 1.0
layout_widths [ 0.333 0.5 0.667 1.0 ]
layout_heights [ 0.333 0.5 0.667 1.0 ]

input type:keyboard {
	xkb_layout "us"
	xkb_variant ""
	repeat_delay 400
	repeat_rate 35
}

input type:touchpad {
	natural_scroll enabled
	tap enabled
	tap_button_map lrm
	dwt enabled
	dwtp enabled
}

bindsym --inhibited --no-repeat $mod+Shift+e exec scrollnag -t warning -m 'Exit Sway?' -B 'Yes, exit Sway' 'uwsm stop'

bindsym --no-repeat $mod+tab scale_workspace overview

default_border pixel 2
default_floating_border pixel 2

focus_follows_mouse no
floating_modifier $mod normal

animations {

	# These keep the windows legible while resizing without crazy flickering or scaling
	crossfade no
	style clip

	# Unfortunately there is no animation for moving windows into columns
	default yes 250 var 3 [ 0.16 1 0.3 1 ]
	fade_in no
	fade_out no
	layer_shell no
}
			'';

		home.packages = [ pkgs.uwsm
			inputs.scroll.packages.${pkgs.stdenv.hostPlatform.system}.default
		];


	};
}
