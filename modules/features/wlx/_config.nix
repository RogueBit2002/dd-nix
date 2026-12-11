{
	lib,
	terminal,
	jq,
	uwsm,
	launcher,
	app-launcher,
	app2unit,
	writeText,
	...
}: writeText "scroll-config" ''
set $mod Mod4

exec uwsm finalize SWAYSOCK I3SOCK XCURSOR_SIZE XCURSOR_THEME

bindsym --no-repeat $mod+Return exec ${lib.getExe app2unit} -- ${lib.getExe terminal}
bindsym --no-repeat $mod+r exec ${lib.getExe launcher}
bindsym --no-repeat $mod+Shift+R exec ${lib.getExe app-launcher}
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

bindsym --no-repeat $mod+y exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe jq} -r '.[] | select(.focused) | .layout')" = "horizontal" ] && scrollmsg move left
bindsym --no-repeat $mod+Shift+y exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe jq} -r '.[] | select(.focused) | .layout')" = "horizontal" ] && scrollmsg move right
bindsym --no-repeat $mod+u exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe jq} -r '.[] | select(.focused) | .layout')" = "vertical" ] && scrollmsg move down
bindsym --no-repeat $mod+Shift+u exec [ "$(scrollmsg -r -t get_workspaces | ${lib.getExe jq} -r '.[] | select(.focused) | .layout')" = "vertical" ] && scrollmsg move up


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

bindsym --inhibited --no-repeat $mod+Shift+e exec scrollnag -t warning -m 'Exit Sway?' -B 'Yes, exit Sway' '${lib.getExe uwsm} stop'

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

''
