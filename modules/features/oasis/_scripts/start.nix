{
	lib,
	systemd,
	coreutils,
	libuuid,
	jq,
	writeShellApplication,
	...
}: let
	exec = writeShellApplication {
		name = "exec";
		text = ''exec "$@"'';
	};
in writeShellApplication {
	name = "oasis-start";
	runtimeInputs = [
		systemd
		coreutils
		libuuid
		jq
	];

	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"
: "''${WAYLAND_DISPLAY?"WAYLAND_DISPLAY is required but not set"}"

wl=$(jq -rn --arg p "$WAYLAND_DISPLAY" '$p|@uri')

if [[ -f "$XDG_RUNTIME_DIR/oasis/by-wl/$wl" ]]; then 
	echo "Oasis is already running for $WAYLAND_DISPLAY" >&2
	exit 1
fi

if [[ $# -lt 2 ]]; then
	echo "Missing arguments"
	exit 1
fi

stop_command=$1
shift 1

id=$(uuidgen --random)
unit="oasis-''${id}.service"

relative_runtime_dir="oasis/by-id/$id"
runtime_dir="$XDG_RUNTIME_DIR/$relative_runtime_dir"

env_args=()

while IFS= read -r -d ''' entry; do
	env_args+=(-E "''${entry%%=*}")
done < <(env -0)

# TODO: Move unit name file creation to ExecStartPost

mkdir -p "$runtime_dir"
mkdir -p "$XDG_RUNTIME_DIR/oasis/by-wl"

ln -sfn \
	"$XDG_RUNTIME_DIR/oasis/by-id/$id" \
	"$XDG_RUNTIME_DIR/oasis/by-wl/$wl"

printf '%s' "$WAYLAND_DISPLAY" > "$XDG_RUNTIME_DIR/oasis/by-id/$id/wayland"

printf '%s' "$unit" > "$runtime_dir/unit"

systemd-run --user \
	--unit "$unit" \
	--collect \
	"''${env_args[@]}" \
	--property RuntimeDirectory="$relative_runtime_dir" \
	--property ExecStop="-${lib.getExe exec} ''${stop_command}" \
	--property ExecStopPost="-${lib.getExe' coreutils "rm"} -f $XDG_RUNTIME_DIR/oasis/by-wl/$wl" \
	"$@"

	'';
}

