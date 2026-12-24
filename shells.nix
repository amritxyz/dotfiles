# nix develop ~/.local/git-repos/dotfiles#c   (or #mingw, #wasi)
{ pkgs }:
{
  c = pkgs.mkShell {
    nativeBuildInputs = with pkgs; [ pkg-config cmake ninja ];
    buildInputs = with pkgs; [
      sdl3 sdl3-ttf sdl3-image SDL2 SDL2_ttf SDL2_image raylib glew glfw libxcrypt
    ];
  };
  mingw = pkgs.pkgsCross.mingw-msvcrt-x86_64.mkShell { };
  wasi = pkgs.pkgsCross.wasi32.mkShell { };
}
