{
  description = "my flake for my system";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.holos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix

        ({ pkgs, ... }: {
          environment.systemPackages = [
          ];
        })
      ];
    };
  };
}
