{
  description = "Python 3.13 development environment";

  inputs = {
    nixpkgs.url = "github:Nixos/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux"; # Adjust to your system
      pkgs = import nixpkgs { 
        inherit system;
        config = {
          allowUnfree = true;
        };
     };
      libs = with pkgs; [
          python313
          python313Packages.pip
          python313Packages.virtualenv
          stdenv.cc.cc.lib
          zlib
          libxcb
          libGL
          glib
          wayland
          libxkbcommon
          xorg.libX11
          dbus
          fontconfig
          freetype
          xorg.libXrender
          xorg.libXext
          xorg.libSM
          xorg.libICE
          xorg.xcbutil
          xorg.xcbutilimage
          xorg.xcbutilkeysyms
          xorg.xcbutilrenderutil
          xorg.xcbutilwm
          linuxPackages.nvidia_x11
          cudaPackages.cudatoolkit
      ];
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = libs;

        shellHook = ''
          if [ ! -d ".venv" ]; then
            python -m venv .venv
          fi
          source .venv/bin/activate
          export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath libs}:$LD_LIBRARY_PATH"
          python --version
        '';
      };
    };
}
