{ ... }: {
	perSystem = { pkgs, lib, ... }: {
		packages.oasis = pkgs.callPackage
			({
				lib,
				systemd,
				coreutils,
				writeShellApplication,
			}@overrides: let
				shell = pkgs.callPackage (import ./_scripts/shell.nix) overrides;
				finalize = pkgs.callPackage (import ./_scripts/finalize.nix) overrides;
				start = pkgs.callPackage (import ./_scripts/start.nix) overrides;
				unit = pkgs.callPackage (import ./_scripts/unit.nix) overrides;
				
				upgrade = pkgs.callPackage (import ./_scripts/upgrade.nix) (overrides // { oasis-unit = unit; });
				stop = pkgs.callPackage (import ./_scripts/stop.nix) (overrides // { oasis-unit = unit; });

			in writeShellApplication {
				name = "oasis";
				runtimeInputs = [ shell finalize start upgrade unit stop ];
				text = ''
COMMAND="''${1:-}"
shift || true

case "$COMMAND" in
	shell)
		exec oasis-shell "$@"
		;;
	finalize)
		exec oasis-finalize "$@"
		;;
	start)
		exec oasis-start "$@"
		;;
	upgrade)
		exec oasis-upgrade "$@"
		;;
	unit)
		exec oasis-unit "$@"
		;;
	stop)
		exec oasis-stop "$@"
		;;
	*)
		echo "Invalid command" >&2
		exit 1
		;;
esac
				'';
			}) { };
	};
}
