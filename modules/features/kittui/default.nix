{ inputs, ... }: {
	perSystem = { pkgs, lib, config, system, ... }: {
		packages.kittui = pkgs.callPackage 
		({
			lib,
			name,
			comment,
			scroll,
			scroll-configs ? [],
			kitty,
			kitty-configs ? [],
			terminal,
			launcher,
			writeShellApplication,
			...
		}@overrides: let
			
			launcher-panel = pkgs.callPackage (import ./_pkgs/launcher-panel.nix) overrides;

			scroll-config = pkgs.callPackage (import ./_pkgs/scroll-config.nix) 
				(overrides // { inherit launcher-panel; });
			
			binary = writeShellApplication {
				name = "start-kittui+${name}";
				runtimeInputs = [
					scroll
				];

				text = ''
SWAY_MOD=$([ -n "''${WAYLAND_DISPLAY:-}" ] && echo Mod1 || echo Mod4)
export SWAY_MOD
export WLR_RENDERER=vulkan

exec ${lib.getExe scroll} --config ${scroll-config}
				'';
			};

		in pkgs.symlinkJoin {
			name = "kittui+${name}";
			paths = [ binary ];
			postBuild = ''
mkdir -p $out/share/wayland-sessions
cat > $out/share/wayland-sessions/kittui2.desktop <<EOF
[Desktop Entry]
Name=${name}
Comment=${comment}
Type=Application
DesktopNames=scroll;sway;wlroots
Keywords=tiling;wayland;compositor;
Exec="''${out}"/bin/${binary.meta.mainProgram}
EOF
			'';

		})
		{
			name = "Kittui";
			comment = "Scroll with Kitty as shell";
			scroll = inputs.scroll.packages.${system}.default;
			scroll-configs = [];
			kitty = pkgs.kitty;
			kitty-configs = [];
			terminal = pkgs.foot;
			launcher = pkgs.fsel;
		};
	};
}
