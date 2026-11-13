{ pkgs, ... }:

{
  home.username = "aaron";
  home.homeDirectory = "/Users/aaron";
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    direnv
    fx
    fzf
    gh
    go
    gping
    htop
    jq
    neovim
    ngrok
    nix-direnv
    oh-my-zsh
    pnpm
    pyenv
    ripgrep
    tmux
    uv
    zsh-autosuggestions
    zsh-syntax-highlighting
  ];

  programs.home-manager.enable = true;
}
