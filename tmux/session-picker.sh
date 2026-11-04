#!/usr/bin/env bash
# Fuzzy-find and delete tmux sessions sorted by most recently used.
# Bound to <prefix> C-f in .tmux.conf.
export PATH="$HOME/.nix-profile/bin:$PATH"

case ${1:-} in
  --list)
    tmux list-sessions -F $'#{session_last_attached}\t#{session_id}\t#{session_name}' \
      | LC_ALL=C sort -rn \
      | cut -f2- \
      | awk -F '\t' -v current="$2" '$1 != current'
    exit
    ;;
  --kill)
    current=$2
    target=${3:-}
    [[ -n "$target" && "$target" != "$current" ]] || exit 0
    name=$(tmux display-message -p -t "$target" '#{session_name}') || exit 1
    printf 'Kill session “%s” and all its panes? [y/N] ' "$name"
    IFS= read -r -n 1 answer
    printf '\n'
    case $answer in
      y|Y) tmux kill-session -t "$target" ;;
    esac
    exit
    ;;
esac

current=$(tmux display-message -p '#{session_id}') || exit 1
printf -v picker_command '%q' "$0"
selection=$("$0" --list "$current" \
  | fzf --reverse --delimiter=$'\t' --with-nth=2.. \
      --footer='Enter: switch · Ctrl-d: delete · Esc: close' \
      --bind="ctrl-d:execute($picker_command --kill '$current' {1})+reload($picker_command --list '$current')") || exit 0
[[ -n "$selection" ]] || exit 0
tmux switch-client -t "${selection%%$'\t'*}"
