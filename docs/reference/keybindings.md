# Keybindings

All keyboard shortcuts across the terminal environment.

## Tmux (Prefix: ++ctrl+space++)

### Navigation

| Binding | Action |
|---------|--------|
| ++prefix+h++ | Focus left pane |
| ++prefix+j++ | Focus down pane |
| ++prefix+k++ | Focus up pane |
| ++prefix+l++ | Focus right pane |

### Splits

| Binding | Action |
|---------|--------|
| ++prefix+shift+backslash++ (`\|`) | Full-height split to the right |
| ++prefix+shift+minus++ (`_`) | Full-width split along the bottom |

### Sessions & Windows

| Binding | Action |
|---------|--------|
| ++prefix+f++ | Sesh picker — open directory as a new window (tab) |
| ++prefix+s++ | Sesh picker — open directory/session as a new session |
| ++prefix+shift+s++ | Scratch session popup |
| ++prefix+shift+f++ | Window switcher |
| ++prefix+period++ | Rename current window |

### Development

| Binding | Action |
|---------|--------|
| ++prefix+g++ | Open Claude Code (fzf directory picker) |
| ++prefix+d++ | Full dev layout (nvim + claude + shell) |
| ++prefix+shift+c++ | Split pane with Claude Code |
| ++prefix+i++ | Cheat sheet lookup (cht.sh) |

### Worktrees

| Binding | Action |
|---------|--------|
| ++prefix+t++ | Switch worktree (worktrunk) |
| ++prefix+shift+t++ | Create worktree and open it as a new named tab |
| ++prefix+shift+x++ | Remove current worktree and close its tab |

### Plugins

| Binding | Action |
|---------|--------|
| ++prefix+shift+i++ | Install tmux plugins (TPM) |

## Spaceman (Modifier: ++alt++)

### Focus

| Binding | Action |
|---------|--------|
| ++alt+h++ | Focus left |
| ++alt+j++ | Focus down |
| ++alt+k++ | Focus up |
| ++alt+l++ | Focus right |
| ++alt+grave++ | Focus next window in the workspace |
| ++alt+shift+grave++ | Focus previous window in the workspace |

### Move

| Binding | Action |
|---------|--------|
| ++alt+shift+h++ | Move or nest tile left |
| ++alt+shift+j++ | Move or nest tile down |
| ++alt+shift+k++ | Move or nest tile up |
| ++alt+shift+l++ | Move or nest tile right |

### Layout

| Binding | Action |
|---------|--------|
| ++alt+slash++ | Toggle root split axis |
| ++alt+minus++ | Shrink focused tile |
| ++alt+equal++ | Grow focused tile |
| ++alt+shift+f++ | Toggle Fullscreen Layout |
| ++alt+shift+space++ | Float or tile focused window |

### Workspaces

| Binding | Action |
|---------|--------|
| ++alt+1++ to ++alt+0++ | Switch to workspace 1-10 |
| ++alt+shift+1++ to ++alt+shift+0++ | Move window to workspace 1-10 |
| ++alt+tab++ | Previous workspace |
| ++alt+shift+tab++ | Move workspace to the next display |

## Shell (Zsh)

| Binding | Action |
|---------|--------|
| ++up++ | Prefix history search backward |
| ++down++ | Prefix history search forward |
| ++ctrl+t++ | FZF file picker |
| ++ctrl+r++ | Atuin history search |
| ++alt+c++ | FZF directory picker |

## Rex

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
