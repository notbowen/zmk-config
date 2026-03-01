{
  description = "ZMK keyboard firmware build environment (functor / xiao_ble)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }: let
    forAllSystems = nixpkgs.lib.genAttrs [ "aarch64-darwin" "x86_64-darwin" ];
  in {
    devShells = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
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
      };
    });
  };
}
