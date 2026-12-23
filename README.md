# nur-packages

Nix packages for [Colonel Byte](https://github.com/colonel-byte) projects, as a flake and a plain `default.nix`.

| Package     | Source                                                                |
| ----------- | --------------------------------------------------------------------- |
| `cargoship` | [`colonel-byte/cargoship`](https://github.com/colonel-byte/cargoship) |

## Usage

```sh
nix run github:colonel-byte/nur-packages#cargoship -- --help
nix profile install github:colonel-byte/nur-packages#cargoship
```

Without flakes:

```sh
nix-build https://github.com/colonel-byte/nur-packages/archive/main.tar.gz -A cargoship
```

## How packages get here

Each `pkgs/<name>/package.nix` is written by the release pipeline of the project it packages (GoReleaser's `nix` publisher) and wraps that release's prebuilt archives. Do not edit those files by hand; the next release overwrites them. `flake.nix` and the top-level `default.nix` are hand-written, and pick up every `pkgs/<name>/package.nix` by themselves.
