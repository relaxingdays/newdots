{
  description = "Cavekit dev environment for the emacs module (isolated from the main dotfiles flake)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          name = "cavekit";
          packages = [
            pkgs.nodejs_22
            pkgs.git
            pkgs.gh
          ];
          shellHook = ''
            echo "cavekit devshell: node $(node --version)"
          '';
        };
      });
    };
}
