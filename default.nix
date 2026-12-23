# Every pkgs/<name>/package.nix, the same discovery flake.nix uses.
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.lib.filesystem.packagesFromDirectoryRecursive {
  inherit (pkgs) callPackage;
  directory = ./pkgs;
}
