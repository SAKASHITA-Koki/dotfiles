{
  description = "System configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-25.05-darwin";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-darwin,
    home-manager,
    ...
  } @inputs:
    let
      createConfig = system: pkgs: username: modules:
        let
          homeDirectory = if nixpkgs.lib.hasSuffix "darwin" system
                          then "/Users/${username}"
                          else "/home/${username}";
          systemPkgs = pkgs.legacyPackages.${system};
        in
        home-manager.lib.homeManagerConfiguration {
          pkgs = systemPkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = modules ++ [
            {
              home.username = username;
              home.homeDirectory = homeDirectory;
            }
          ];
        };
    in
    {

      homeConfigurations = {
        imac2017 = createConfig "x86_64-darwin" nixpkgs-darwin "imac2017" [
          ./.config/home-manager/home.nix
        ];
      };

    };
}
