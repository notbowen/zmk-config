# Development shell for building ZMK locally (nix-darwin / NixOS).
# Run: nix develop  (or nix-shell dev-shell.nix if no flake)
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  buildInputs = with pkgs; [
    (python3.withPackages (ps: [ ps.west ps.pyelftools ]))
    cmake
    ninja
    gcc-arm-embedded
    dtc
  ];
  shellHook = ''
    export ZEPHYR_TOOLCHAIN_VARIANT=gnuarmemb
    export GNUARMEMB_TOOLCHAIN_PATH="${pkgs.gcc-arm-embedded}"
  '';
}
