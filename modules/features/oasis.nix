{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.oasis = pkgs.callPackage
			({
				systemd,
				coreutils,
				writeShellApplication,
				symlinkJoin
			}: let
				start = writeShellApplication {
					name = "oasis-start";
					runtimeInputs = [ systemd ];
					text = ''
export OASIS_UNIT="oasis-$$.scope"
systemd-run --user --scope --unit $OASIS_UNIT "$@"
'';
				};

				finalize = writeShellApplication {
					name = "oasis-finalize";
					runtimeInputs = [ systemd ];
					text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is not set"}"
: "''${OASIS_UNIT?"OASUS_UNIT is not set"}"

if systemctl --user show-environment | grep -q '^WAYLAND_DISPLAY=' ||
	systemctl --user is-active --quiet graphical-session.target; then
		
	exit 0
fi
	
drop_in=$XDG_RUNTIME_DIR/systemd/user/''${OASIS_UNIT}.d/oasis-finalize.conf
drop_in_dir=$(dirname "$drop_in")
mkdir -p "$drop_in_dir"

cat <<EOF > "$drop_in"
[Unit]
Requires=graphical-session.target
Before=graphical-session.target
PartOf=graphical-session.target
EOF

systemd-run --user \
	--unit oasis-cleanup.service \
	--collect \
	--property Type=oneshot \
	--property RemainAfterExit=true \
	--property PartOf="$OASIS_UNIT" \
	--property Before="$OASIS_UNIT" \
	--property ExecStop="systemctl --user unset-environment WAYLAND_DISPLAY DISPLAY SWAYSOCK" \
	--property ExecStop="${lib.getExe' coreutils "rm"} -rf $drop_in_dir" \
	true

systemctl --user import-environment WAYLAND_DISPLAY DISPLAY SWAYSOCK
systemctl --user daemon-reload

# daemon-reload doesn't start graphical-session.target even though the unit `Requires` it.
# This systemd-run tricks systemd into actually starting it
systemd-run --user --scope --property Requires=graphical-session.target true
'';
				};


			in symlinkJoin {
				name = "oasis";
				paths = [ start finalize ];

				meta.mainProgram = "oasis-start";
			}) { };
	};
}
