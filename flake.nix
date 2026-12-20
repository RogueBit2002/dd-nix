{
	inputs = {
		flake-parts.url = "github:hercules-ci/flake-parts";
		
		import-tree.url = "github:vic/import-tree";
		
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
		
		nixos-hardware.url = "github:NixOS/nixos-hardware";

		impermanence.url = "github:nix-community/impermanence?rev=fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2";
		impermanence.inputs.nixpkgs.follows = "nixpkgs";
		impermanence.inputs.home-manager.follows = "";

		home-manager.url = "github:nix-community/home-manager/release-26.11";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";
		
		pancake.url = "github:RogueBit2002/pancake.nvim";

		sops-nix.url = "github:Mic92/sops-nix?rev=d797e27c9d03344ffafabb8552549441517b04df";
		sops-nix.inputs.nixpkgs.follows = "nixpkgs";

		opencode.url = "github:anomalyco/opencode?rev=70f74112e3f4a33ea1af8209c979a5060d7d2a36";

		textfox.url = "github:adriankarlen/textfox?rev=79f83918e21b4f310b7de811ae12757eab6a561d";

		fsel.url = "github:Mjoyufull/fsel/4.1.0";
		otter-launcher.url = "github:kuokuo123/otter-launcher?rev=be3a03ede5e25622fe07c6c9b7ba8782c0df27cb";

		scroll.url = "github:Diax170/scroll-flake";
	};

	outputs = inputs: inputs.flake-parts.lib.mkFlake
		{ inherit inputs; }
		(inputs.import-tree
			(i: i.filterNot (inputs.nixpkgs.lib.hasInfix "/."))
			(i: i.filterNot (inputs.nixpkgs.lib.hasInfix "/_"))
			(i: i.filterNot (path: path == "/flake.nix"))
			(i: i ./.));
		#(inputs.import-tree.filterNot (path: (inputs.nixpkgs.lib.hasInfix "/." path) || (inputs.nixpkgs.lib.hasInfix "/_" path)) ./modules);
}
