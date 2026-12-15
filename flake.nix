{
  description = "Development environment for share-ui";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";

    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["aarch64-darwin" "aarch64-linux" "x86_64-linux"];

      perSystem = {
        pkgs,
        self',
        ...
      }: {
        devShells.default = pkgs.mkShell {
          name = "share-ui-shell";
          packages = [
            pkgs.nodejs_22
            pkgs.git
            pkgs.nixd
          ];
        };

        formatter = pkgs.alejandra;
      };
    };
}
