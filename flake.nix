{
	inputs = {
		flake-parts.url = "github:hercules-ci/flake-parts";
		
		import-tree.url = "github:vic/import-tree";
		
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
		
		nixos-hardware.url = "github:NixOS/nixos-hardware";

		impermanence.url = "github:nix-community/impermanence";
		impermanence.inputs.nixpkgs.follows = "nixpkgs";
		impermanence.inputs.home-manager.follows = "";

		home-manager.url = "github:nix-community/home-manager/release-26.05";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";
		
		hyprland.url = "github:hyprwm/Hyprland?tag=v0.55.0";
		pancake.url = "github:RogueBit2002/pancake.nvim";

		sops-nix.url = "github:Mic92/sops-nix?rev=f1406619a3884cd5c47992a70b8b35c9c0fcb4c9";
		sops-nix.inputs.nixpkgs.follows = "nixpkgs";

		opencode.url = "github:anomalyco/opencode?rev=70f74112e3f4a33ea1af8209c979a5060d7d2a36";
	};

	outputs = inputs: inputs.flake-parts.lib.mkFlake
		{ inherit inputs; }
		(inputs.import-tree.filterNot (inputs.nixpkgs.lib.hasInfix "/.") ./modules);
}
