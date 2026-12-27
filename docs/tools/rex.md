# Rex

Rex is the terminal.

## Configuration

`~/.config/rex/init.lua` is a symlink to `rex/init.lua` in the chezmoi source, so edits land in the repo.

## Keybindings

The main ones; `rex/init.lua` has the full list.

| Binding | Action |
|---------|--------|
| ++ctrl+space++ then ++h++ / ++j++ / ++k++ / ++l++ | Focus pane left / down / up / right |
| ++ctrl+space++ then ++s++ | Jump to a session or start one |
| ++ctrl+space++ then ++g++ | Jump to a worktree or create one |
| ++ctrl+space++ then ++shift+t++ | New tab |
| ++ctrl+space++ then ++a++ | Pick an agent across all sessions |
| ++ctrl+space++ then ++shift+v++ / ++shift+c++ | Claude in a split right / below |
| ++ctrl+space++ then ++u++ | Open URLs from the current pane |
| ++ctrl+space++ then ++r++ | Reload config |
