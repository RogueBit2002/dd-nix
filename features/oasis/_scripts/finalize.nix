{
	lib,
	systemd,
	coreutils,
	libuuid,
	jq,
	writeShellApplication,
	...
}: writeShellApplication {
	name = "oasis-finalize";
	runtimeInputs = [
		systemd
		coreutils
		libuuid
		jq
	];

	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${OASIS_SHELL_ID?"OASIS_SHELL_ID is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

if [[ ! -f "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/unit" ]]; then
	echo "Missing unit file for $OASIS_SHELL_ID" >&2
	exit 1
fi

unit=$(cat "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/unit")

wl=$(jq -rn --arg p "$WAYLAND_DISPLAY" '$p|@uri')

mkdir -p "$XDG_RUNTIME_DIR/oasis/by-wl"
ln -sfn \
	"$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID" \
	"$XDG_RUNTIME_DIR/oasis/by-wl/$wl"

printf '%s' "$WAYLAND_DISPLAY" > "$XDG_RUNTIME_DIR/oasis/by-id/$OASIS_SHELL_ID/wayland"

drop_in=$XDG_RUNTIME_DIR/systemd/user/''${unit}.d/oasis-finalize.conf
drop_in_dir=$(dirname "$drop_in")
mkdir -p "$drop_in_dir"

cat >"$drop_in" <<EOF
[Service]
ExecStopPost=-${lib.getExe' coreutils "rm"} -f $XDG_RUNTIME_DIR/oasis/by-wl/$wl
EOF

systemctl --user daemon-reload
	'';
}

