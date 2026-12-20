{
	systemd,
	coreutils,
	jq,
	writeShellApplication,
	oasis-unit,
	...
}: writeShellApplication {
	name = "oasis-stop";
	runtimeInputs = [
		systemd
		coreutils
		jq
		oasis-unit
	];
	
	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

#wl=$(jq -rn --arg p "$WAYLAND_DISPLAY" '$p|@uri')
#unit=$(cat "$XDG_RUNTIME_DIR/oasis/by-wl/$wl/unit")

unit=$(oasis-unit)
systemctl --user stop "$unit"
'';
			}
