{
	lib,
	kitty,
	launcher-panel,
	writeText,
	...
}: writeText "scroll-config" ''

set $mod Mod4

set $term ${lib.getExe kitty}

set $menu ${lib.getExe launcher-panel}

bindsym --no-repeat $mod+Return exec $term
bindsym --no-repeat $mod+r exec $menu
bindsym --no-repeat $mod+q kill

bindsym --no-repeat $mod+h focus left
bindsym --no-repeat $mod+j focus down
bindsym --no-repeat $mod+k focus up
bindsym --no-repeat $mod+l focus right

bindsym --no-repeat $mod+Shift+h move left nomode
bindsym --no-repeat $mod+Shift+j move down nomode
bindsym --no-repeat $mod+Shift+k move up nomode
bindsym --no-repeat $mod+Shift+l move right nomode

bindsym --no-repeat $mod+n move left
bindsym --no-repeat $mod+m move down
bindsym --no-repeat $mod+comma move up
bindsym --no-repeat $mod+period move right

bindsym --no-repeat $mod+y cycle_size h next
bindsym --no-repeat $mod+Shift+y cycle_size h prev

bindsym --no-repeat $mod+u cycle_size v next
bindsym --no-repeat $mod+Shift+u cycle_size v prev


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

bindsym --inhibited --no-repeat $mod+Shift+e exec scrollnag -t warning -m 'Exit Sway?' -B 'Yes, exit Sway' 'scrollmsg exit'
''
