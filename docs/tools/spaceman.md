# Spaceman

[Spaceman](https://anoma.ly/spaceman/) is a tiling window manager for macOS.

## Configuration

`~/Library/Application Support/Spaceman/config.toml` is a symlink to `spaceman/config.toml` in the chezmoi source, so changes made with `spaceman config set` land in the repo. Edits apply when the file changes.

```shell
spaceman config show
spaceman config-check "$HOME/Library/Application Support/Spaceman/config.toml"
```

## Keybindings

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

## App Assignments

Rules in `config.toml` open every window of these apps in a set workspace. Switch with ++alt++ + the workspace key, move a window there with ++alt+shift++ + the key.

| App | Workspace |
|-----|-----------|
| Obsidian | 1 |
| Slack | 3 |
| VS Code, Zed | D |
| Ghostty | F |
| Zen Browser, Moonlight | G |
| Discord | M |
| Claude | Q |
| Firefox, Chrome | R |
| Spotify | Y |

iPhone Simulator, OpenSuperWhisper, Ollama and Battle.net float. A newly added workspace letter gets its shortcut on the next Spaceman start.
