{
	coreutils,
	systemd,
	writeShellApplication,
	jq,
	oasis-unit,
	...
}: writeShellApplication {
	name = "oasis-upgrade";
	runtimeInputs = [
		systemd
		coreutils
		jq
		oasis-unit
	];

	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

if systemctl --user show-environment | grep -q '^WAYLAND_DISPLAY='; then
	echo "WAYLAND_DISPLAY already imported into environment" >&2
	exit 1
fi

if systemctl --user is-active --quiet graphical-session.target; then
	echo "graphical-session.target already active" >&2
	exit  1
fi

#wl=$(jq -rn --arg p "$WAYLAND_DISPLAY" '$p|@uri')
#unit=$(cat "$XDG_RUNTIME_DIR/oasis/by-wl/$wl/unit")
unit=$(oasis-unit)

drop_in=$XDG_RUNTIME_DIR/systemd/user/''${unit}.d/oasis-upgrade.conf
drop_in_dir=$(dirname "$drop_in")
mkdir -p "$drop_in_dir"

cat >"$drop_in" <<EOF
[Unit]
Requires=graphical-session.target
Before=graphical-session.target
PartOf=graphical-session.target

[Service]
ExecStop=-systemctl --user unset-environment $@
EOF

systemctl --user import-environment "$@"
systemctl --user daemon-reload

# daemon-reload doesn't start graphical-session.target even though the unit `Requires` it.
# This systemd-run tricks systemd into actually starting it
systemd-run --user --scope --property Requires=graphical-session.target true
	'';
}

