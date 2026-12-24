{flake, ...}: {
  imports = [
    flake.homeModules.default
    flake.homeModules.direnv
    flake.homeModules.helix
    flake.homeModules.fish
    flake.homeModules.fzf
    flake.homeModules.git
    flake.homeModules.ghostty
    flake.homeModules.jetbrains
    flake.homeModules.k8s
    flake.homeModules.music
    flake.homeModules.neovim
    flake.homeModules.onepassword
    flake.homeModules.ptpython
    flake.homeModules.wm
    flake.homeModules.xdg
  ];
}
