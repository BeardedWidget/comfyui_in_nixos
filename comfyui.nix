{ pkgs ? import <nixpkgs> {
    overlays = [
      (final: prev: {
        cudaPackages = prev.cudaPackages.overrideScope (_final: _prev: 
          let 
            inherit (prev) zluda; 
            lib = prev.lib;
          in 
          lib.genAttrs ["cudatoolkit" "cudnn" "libcusparse" "libcufft" "libnccl" "cuda_nvml_dev"] (_: zluda) // {
            backendStdenv = prev.stdenv;
            cuda_cccl = {
              dev = zluda;
            };
            cuda_cudart = {
              dev = zluda;
              lib = zluda;
              static = zluda;
            };
            libcublas = {
              dev = zluda;
              lib = zluda;
              static = zluda;
            };
          }
        );
      })
    ];
  } 
}:

let
  deps = with pkgs; [
    bash
    (python313.withPackages (p: with p; [
      pip
    ]))
    zluda
  ];

  libs = with pkgs; [
    stdenv.cc.cc.lib
    zstd
    libGL
    glib
    zluda
  ];
in
pkgs.mkShell {
  buildInputs = deps;
  
  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath libs}:$LD_LIBRARY_PATH
  '';
}
