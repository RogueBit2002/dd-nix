{ ... }: {
	perSystem = { pkgs, lib, config, ... }: {
		packages.tmux = pkgs.callPackage 
		({
			tmux,
			symlinkJoin
		}: symlinkJoin {
			name = "tmux";
			paths = [ tmux ];
			nativeBuildInputs = [ pkgs.makeWrapper ];

			postBuild = ''
				wrapProgram $out/bin/tmux \
					--add-flag -f \
					--add-flag ${./tmux.conf}
			'';

			meta.mainProgram = "tmux";
		}) { };
	};
}
