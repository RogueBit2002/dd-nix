{ inputs, ... }: {

	_module.args.mkHomeFromNixos = 
		nixos:
		user: 
		{ extraSpecialArgs ? { }, modules ? [ ] }: 
		inputs.home-manager.lib.homeManagerConfiguration {
			pkgs = nixos.pkgs;
			inherit extraSpecialArgs;

			modules = [({ ... }: {
				home.username = user;
  				home.homeDirectory = nixos.config.users.users.${user}.home;
			})] ++ modules;
		};

}
