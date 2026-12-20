{
	coreutils,
	systemd,
	jq,
	writeShellApplication,
	...
}: writeShellApplication {
	name = "oasis-unit";
	runtimeInputs = [
		coreutils
		systemd
		jq
	];

	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

wl=$(jq -rn --arg p "$WAYLAND_DISPLAY" '$p|@uri')

if [[ -f "$XDG_RUNTIME_DIR/oasis/by-wl/$wl/unit" ]]; then

	unit=$(cat "$XDG_RUNTIME_DIR/oasis/by-wl/$wl/unit")
else
	if [[ -z "''${OASIS_SHELL_ID:-}" || ! -f "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/wayland" ]]; then
		echo "Couldn't locate unit" >&2
		exit 1
	fi
	
	if ! cmp -s "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/wayland" <(printf '%s' "$WAYLAND_DISPLAY"); then
		echo "Wayland session from shell doesn't match current wayland session" >&2
		exit 1
	fi

	unit=$(cat "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/unit")
fi

printf '%s' "$unit"
	'';
}
