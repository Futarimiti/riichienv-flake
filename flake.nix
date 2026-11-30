{
  description = "High-Performance Research Environment for Riichi Mahjong";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
    riichienv = {
      url = "github:smly/RiichiEnv";
      flake = false;
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { inputs, ... }:
      {
        perSystem =
          { pkgs, ... }:
          {
            packages = rec {
              default = riichienv;
              riichienv = pkgs.callPackage ./riichienv.nix {
                src = inputs.riichienv;
              };
              python = pkgs.callPackage (
                { python3 }: python3.withPackages (_: [ riichienv ])
              ) { };
            };
          };

        systems = [
          "x86_64-linux"
          "aarch64-linux"
          "x86_64-darwin"
          "aarch64-darwin"
        ];
      }
    );

  nixConfig = {
    extra-substituters = [ "https://futarimiti.cachix.org" ];
    extra-trusted-public-keys = [
      "futarimiti.cachix.org-1:IGMsvnbRz4LniUy06SNfCVJfLxt6rV3c33//Fb75/2g=c"
    ];
  };
}
