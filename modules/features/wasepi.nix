{ ... }: {
	perSystem = { pkgs, lib, config, ... }: {
		packages.wasepi = pkgs.callPackage
			({
				dex,
				desktop-file-utils,
				writeShellApplication,
			}: writeShellApplication {
				name = "wasepi";
				
				runtimeInputs = [ dex ];

				text = ''
					: "''${XDG_DATA_DIRS:?XDG_DATA_DIRS is not set}"

					IFS=: read -ra data_dirs <<< "$XDG_DATA_DIRS"

					session_dirs=()
					for dir in "''${data_dirs[@]}"; do
    					session_dirs+=("''${dir}/wayland-sessions")
					done

					desktop_files=()
					declare -A seen_files

					for dir in "''${session_dirs[@]}"; do
    					[[ -d "$dir" ]] || continue

    					while IFS= read -r -d ''' file; do
							canonical_path=$(realpath -e "$file") || continue

							[[ -n "''${seen_files[$canonical_path]+x}" ]] && continue
							
							seen_files["$canonical_path"]=1

							echo "Trying $file"
							desktop-file-validate "$canonical_path" >/dev/null 2>&1 || continue
        					
							desktop_files+=("$canonical_path")
    					done < <(find -L "''${dir}/" -type f -name '*.desktop' -print0)
					done

					declare -p desktop_files
				'';
			})
			{

			};
	};
}
