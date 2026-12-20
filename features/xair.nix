{ self, ... }: {

	flake.homeModules.xair = { pkgs, lib, config, ... }: let
		cfg = config.programs.xair;
	in {
	
		options.programs.xair = {
			enable = lib.mkEnableOption "enable xair";

			package = lib.mkOption {
				type = lib.types.package;
				default = self.packages.${pkgs.stdenv.hostPlatform.system}.xair;
			};
		};

		config = lib.mkIf cfg.enable {
			home.packages = [ cfg.package ];
		};
	};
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
run_always=0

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
		--run-always)
			run_always=1
			shift 1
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
	if [[ "$run_always" -eq 0 ]]; then
		echo "Parent unit not active and --run-always not specified" >&2
		exit 1
	fi

	parent=""
fi

unit="xair-$$" # TODO: Improve naming

args=()

if [[ -n "$parent" ]]; then
	args+=("--property=PartOf=$parent")
	args+=("--property=After=$parent")
fi

exec systemd-run --user \
	--scope \
	--unit "$unit" \
	"''${args[@]}" \
	--property TimeoutStopSec="$timeout" \
	"$@"
'';
		}) {};
	};
}
