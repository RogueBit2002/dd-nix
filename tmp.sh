#!/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
set -o errexit
set -o nounset
set -o pipefail

export PATH="/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:$PATH"

: "${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is not set"}"
: "${OASIS_UNIT?"OASUS_UNIT is not set"}"

if systemctl --user show-environment | grep -q '^WAYLAND_DISPLAY=' ||
	systemctl --user is-active --quiet graphical-session.target; then
	echo "Exiting early...."		
	exit 0
fi
	
drop_in=$XDG_RUNTIME_DIR/systemd/user/${OASIS_UNIT}.d/oasis-finalize.conf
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
	--property Type=oneshot \
	--property RemainAfterExit=true \
	--property PartOf="$OASIS_UNIT" \
	--property Before="$OASIS_UNIT" \
	--property ExecStop="systemctl --user unset-environment WAYLAND_DISPLAY DISPLAY SWAYSOCK" \
	--property ExecStop="/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/rm -rf $drop_in_dir" \
	true

systemctl --user import-environment WAYLAND_DISPLAY DISPLAY SWAYSOCK
systemctl --user daemon-reload

# daemon-reload doesn't start graphical-session.target even though the unit `Requires` it.
# This systemd-run tricks systemd into actually starting it
systemd-run --user --scope --property Requires=graphical-session.target true

