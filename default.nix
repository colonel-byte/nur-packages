# Every pkgs/<name>/package.nix, plus shell completions. flake.nix imports this file.
{
  pkgs ? import <nixpkgs> { },
}:
let
  inherit (pkgs) lib stdenv;
  # pkgs/ is generated and must not be edited, so completions are added here.
  # Assumes every package has a cobra-style `<cmd> completion <shell>` subcommand.
  withCompletions =
    drv:
    drv.overrideAttrs (old: {
      postInstall =
        (old.postInstall or "")
        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
          installShellCompletion --cmd ${drv.meta.mainProgram} \
            --bash <($out/bin/${drv.meta.mainProgram} completion bash) \
            --fish <($out/bin/${drv.meta.mainProgram} completion fish) \
            --zsh  <($out/bin/${drv.meta.mainProgram} completion zsh)
        '';
    });
in
lib.mapAttrs (_: withCompletions) (
  lib.filesystem.packagesFromDirectoryRecursive {
    inherit (pkgs) callPackage;
    directory = ./pkgs;
  }
)
