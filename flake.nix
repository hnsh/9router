{
  description = "9Router - FREE AI Router & Token Saver web dashboard";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nodejs_22
            npm
          ];
          shellHook = ''
            echo "9Router development environment"
            echo "Run: npm install && npm run dev"
          '';
        };
      }
    );
}
