{
  description = "Minimal ESP32-S3 ESP-IDF devShell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-esp-dev = {
      url = "github:mirrexagon/nixpkgs-esp-dev";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-esp-dev }:
    let
      system = "x86_64-linux";
      fixOverlay = final: prev: {
        python310 = prev.python311;
      };
      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          fixOverlay
          nixpkgs-esp-dev.overlays.default
        ];
        config.permittedInsecurePackages = [
          "python3.14-ecdsa-0.19.2"
        ];
      };

      esp-idf-s3-minimal = pkgs.esp-idf-full.override {
        toolsToInclude = [
          "xtensa-esp-elf" # Core ESP32-S3 GCC cross-compiler
          "esp32ulp-elf"   # ESP32-S3 ULP coprocessor toolchain
          # Add "openocd-esp32" here only if you use JTAG debugging
          # Add "xtensa-esp-elf-gdb" here only if you use GDB debugging
        ];
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          esp-idf-s3-minimal
          pkgs.picocom
        ];
      };
    };
}

