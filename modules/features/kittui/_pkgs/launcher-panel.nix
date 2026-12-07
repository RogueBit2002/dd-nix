{
	lib,
	kitty,
	kitty-configs ? [],
	launcher,
	writeShellScriptBin,
	...
}: writeShellScriptBin "launcher" ''
exec ${lib.getExe' kitty "kitten"} panel ${ builtins.foldl' (acc: c: "${acc} --config ${c}") "" kitty-configs} \
	--edge center-sized \
	--layer top \
	--lines 25 \
	--columns 40 \
	--focus-policy exclusive \
	--grab-keyboard \
	${lib.getExe launcher}
''
