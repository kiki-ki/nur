{
  description = "Nix packages for kiki-ki's tools";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      packagesFor = system: lib.mapAttrs (name: _: nixpkgs.legacyPackages.${system}.callPackage ./pkgs/${name} { }) (builtins.readDir ./pkgs);
    in
    {
      packages = lib.genAttrs systems packagesFor;
    };
}
