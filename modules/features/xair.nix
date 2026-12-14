{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.xair = pkgs.callPackage
		({
			systemd,
			writeShellApplication,
		}: writeShellApplication {
			name = "xair";
			runtimeInputs = [ systemd ];
			text = ''
parent="''${XAIR_PARENT:-graphical-session.target}"
timeout="''${XAIR_TIMEOUT:-3}"
while [[ $# -gt 0 ]]; do
	case "$1" in
		--parent)
			[[ $# -ge 2 && -n "$2" ]] || {
				echo "Missing parent value" >&2
				exit 1
			}
			parent="$2"
			shift 2
			;;
		--timeout)
			[[ $# -ge 2 && -n "$2" ]] || {
				echo "Missing timeout value" >&2
				exit 1
			}
			timeout="$2"
			shift 2
			;;
		--)
			shift
			break
			;;
		-*)
			echo "Unknown option: $1" >&2
			exit 1
			;;
		*)
			break
			;;
	esac
done

if [[ $# -eq 0 ]]; then
	echo "No command provided" >&2
	exit 1
fi

if ! systemctl --user is-active --quiet "$parent"; then
	echo "Parent unit not active" >&2
	exit 1
fi

unit="xair-$$" # TODO: Improve naming

exec systemd-run --user \
	--scope \
	--unit "$unit" \
	--property PartOf="$parent" \
	--property After="$parent" \
	--property TimeoutStopSec="$timeout" \
	"$@"
'';
		}) {};
	};
}
