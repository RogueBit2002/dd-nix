{
	systemd,
	coreutils,
	libuuid,
	writeShellApplication,
	...
}: writeShellApplication {
	name = "oasis-shell";
	runtimeInputs = [
		systemd
		coreutils
		libuuid
	];

	text = ''
: "''${XDG_RUNTIME_DIR?"XDG_RUNTIME_DIR is required but not set"}"

if [[ $# -eq 0 ]]; then
	echo "Missing command"
	exit 1
fi

id=$(uuidgen --random)
unit="oasis-''${id}.service"

relative_runtime_dir="oasis/by-id/$id"
runtime_dir="$XDG_RUNTIME_DIR/$relative_runtime_dir"

env_args=()

while IFS= read -r -d ''' entry; do
	env_args+=(-E "''${entry%%=*}")
done < <(env -0)

mkdir -p "$runtime_dir"
printf '%s' "$unit" > "$runtime_dir/unit"

exec systemd-run --user \
	--unit "$unit" \
	--wait \
	--collect \
	"''${env_args[@]}" \
	-E OASIS_SHELL_ID="$id" \
	--property RuntimeDirectory="$relative_runtime_dir" \
	"$@"

	'';
}

