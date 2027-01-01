{
  description = "A Linux driver for the fingerprint sensor ELAN 04f3:0903";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/release-25.11";
  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in {
    nixosModules.default = import ./module.nix;
    packages.x86_64-linux.default = pkgs.libfprint.overrideAttrs (old: {
      patches = (old.patches or []) ++ [./elan-0903-own-matching.patch];
    });
  };
}
