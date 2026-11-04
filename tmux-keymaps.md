# Tmux keymaps

## Sessions

`<prefix>C` -- New session (with name prompt)
`<prefix><C-f>` -- Switch session (fzf)

In the session picker, `Enter` switches sessions, `Ctrl-d` deletes the selected
session after confirmation (`y`), and `Esc` closes the picker. Deleting a session
terminates the programs in all its panes, then refreshes the picker. The current
session is excluded from the list.

## Save and restore

The prefix is `Ctrl-a`.

`<prefix><C-s>` -- Save sessions, windows, and pane layouts
`<prefix><C-r>` -- Restore the last saved layout

Continuum saves automatically every 15 minutes and restores when a new tmux
server starts. On a fresh install, save once manually before closing tmux;
otherwise startup restore reports "Tmux resurrect file not found!" until the
first automatic save.

## Windows

`<prefix>c` -- New window (with name prompt)
`<prefix>,` -- Rename window
`<prefix><C-h>` -- Previous window
`<prefix><C-l>` -- Next window
`<M-Tab>` -- Toggle last window
`<prefix><S-Left>` -- Reorder window left
`<prefix><S-Right>` -- Reorder window right

## Panes

`<prefix>\` -- Vertical split
`<prefix>-` -- Horizontal split
`<prefix>h` -- Move left
`<prefix>j` -- Move down
`<prefix>k` -- Move up
`<prefix>l` -- Move right
`<prefix>H` -- Resize left
`<prefix>J` -- Resize down
`<prefix>K` -- Resize up
`<prefix>L` -- Resize right

## Other

`<prefix>r` -- Reload config
