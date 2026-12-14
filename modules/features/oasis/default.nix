{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.oasis = pkgs.callPackage
			({
				systemd,
				coreutils,
				writeShellApplication,
				symlinkJoin
			}: let
				exec = writeShellApplication {
					name = "oasis-exec";
					excludeShellChecks = [ "SC1090" ];
					text = ''exec "$@"'';

				};
			
			start = writeShellApplication {
				name = "oasis-start";
				runtimeInputs = [
					systemd
					coreutils
				];

				text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

if [[ $# -lt 2 ]]; then
	echo "Missing arguments"
	exit 2
fi

stop_command=$1
shift 1

relative_runtime_dir="oasis/$WAYLAND_DISPLAY"
runtime_dir="$XDG_RUNTIME_DIR/$relative_runtime_dir"

unit_name="oasis-''${WAYLAND_DISPLAY}.service"

env_args=()

while IFS= read -r -d ''' entry; do
	env_args+=(-E "''${entry%%=*}")
done < <(env -0)


systemd-run --user \
	--unit "$unit_name" \
	--collect \
	"''${env_args[@]}" \
	--property RuntimeDirectory="$relative_runtime_dir" \
	--property ExecStop="-${lib.getExe exec} ''${stop_command}" \
	"$@"

mkdir -p "$runtime_dir"
echo "$unit_name" > "$runtime_dir/unit"
				'';
			};

			upgrade = writeShellApplication {
				name = "oasis-upgrade";
				runtimeInputs = [
					systemd
					coreutils
				];


				text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"


if systemctl --user show-environment | grep -q '^WAYLAND_DISPLAY=' ||
	systemctl --user is-active --quiet graphical-session.target; then

	echo "Not root wayland session"
	exit 0
fi

unit=$(cat "$XDG_RUNTIME_DIR/oasis/$WAYLAND_DISPLAY/unit")

drop_in=$XDG_RUNTIME_DIR/systemd/user/''${unit}.d/oasis-upgrade.conf
drop_in_dir=$(dirname "$drop_in")
mkdir -p "$drop_in_dir"

cat >"$drop_in" <<EOF
[Unit]
Requires=graphical-session.target
Before=graphical-session.target
PartOf=graphical-session.target

[Service]
ExecStop=-${lib.getExe' coreutils "rm"} -rf ''${drop_in_dir}
ExecStop=-systemctl --user unset-environment $@
EOF

systemctl --user import-environment "$@"
systemctl --user daemon-reload

# daemon-reload doesn't start graphical-session.target even though the unit `Requires` it.
# This systemd-run tricks systemd into actually starting it
systemd-run --user --scope --property Requires=graphical-session.target true
				'';
			};

			unit = writeShellApplication {
				name = "oasis-unit";
				runtimeInputs = [
					coreutils
				];

				text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

unit=$(cat "$XDG_RUNTIME_DIR/oasis/$WAYLAND_DISPLAY/unit")
printf '%s' "$unit"

				'';
			};

			stop = writeShellApplication {
				name = "oasis-stop";
				runtimeInputs = [
					systemd
					coreutils
				];
				text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

unit=$(cat "$XDG_RUNTIME_DIR/oasis/$WAYLAND_DISPLAY/unit")

systemctl --user stop "$unit"

				'';
			};

			in symlinkJoin {
				name = "oasis";
				paths = [ start stop upgrade unit ];

				meta.mainProgram = "oasis-start";
			}) { };
	};
}
