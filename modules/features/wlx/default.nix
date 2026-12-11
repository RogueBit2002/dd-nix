{ inputs, ... }: {
	perSystem = { pkgs, lib, config, system, ... }: {
		packages.wlx = pkgs.callPackage
		({
			scroll,
			uwsm,
			terminal,
			launcher,
			app-launcher,
			symlinkJoin,
			writeShellScriptBin,
			callPackage,
			...
		}@overrides: let
			config = callPackage (import ./_config.nix) overrides;
			
			binary = writeShellScriptBin "wlx" ''
exec ${lib.getExe scroll} --config ${config}
			'';
		in symlinkJoin {
			name = "wlx";

			paths = [ binary ];
			postBuild = ''
mkdir -p $out/share/wayland-sessions
cat > $out/share/wayland-sessions/kittui2.desktop <<EOF
[Desktop Entry]
Name=wlx
Comment=scroll
Type=Application
DesktopNames=wlx;scroll;sway;wlroots
Keywords=tiling;wayland;compositor;
Exec="''${out}"/bin/${binary.meta.mainProgram}
EOF
'';
			meta.mainProgram = "wlx";
		})
		{
			scroll = inputs.scroll.packages.${system}.default;
			terminal = pkgs.foot;
			launcher = pkgs.fuzzel;
			app-launcher = pkgs.fuzzel;

		};
	};
}
