{ ... }: {
	flake.homeModules.hyprland-lua-bundles = { config, pkgs, lib, ... }: let
		cfg = config.wayland.windowManager.hyprland.lua-bundles;
	in {	
		options.wayland.windowManager.hyprland.lua-bundles = lib.mkOption {
			type = lib.types.listOf lib.types.path;
			default = [];
		};

		config.wayland.windowManager.hyprland.extraConfig = ''
${ cfg
|> builtins.map(b: "package.path = \"${b}/?.lua;${b}/?/init.lua;\" .. package.path")
|> builtins.foldl' (lines: line: "${lines}${line}\n") ""
}

${ cfg
|> builtins.filter (b: builtins.pathExists (b + /hyprland.lua))
|> builtins.map(b: "dofile \"${b}/hyprland.lua\"")
|> builtins.foldl'(lines: line: "${lines}${line}\n") ""
}
		'';
	};
}
