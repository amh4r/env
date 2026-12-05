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

  home.file.".tmux/nix-plugins.conf".text = with pkgs.tmuxPlugins; ''
    run-shell "${prefix-highlight.rtp}"
    run-shell "${resurrect.rtp}"
    run-shell "${continuum.rtp}"
  '';

  programs.home-manager.enable = true;
}
