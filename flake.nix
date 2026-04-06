# Shared flake.nix for all projects in /Users/paulkiley/lab
# This ensures consistent CUE version and tooling across all projects
# Push to GitHub for team-wide consistency

{
  description = "Shared development shell for /Users/paulkiley/lab projects";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "lab-shared-devshell";

          buildInputs = [
            pkgs.uv
            pkgs.cue
            pkgs.git
            pkgs.python312
           ];

          shellHook = ''
            export LAB_ROOT="$PWD"
            echo "🛡️ Shared Lab DevShell Activated"
            echo "CUE version: $(cue version)"
            echo "UV version: $(uv --version)"
            echo "Git remote: $(git remote get-url origin 2>/dev/null || echo 'not configured')"
            '';
         };
      }
     );
}
