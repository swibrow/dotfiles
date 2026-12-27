# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository. `AGENTS.md` is the default and the source of truth: Claude Code reads it natively (2.1.277+), as Codex and the others already did. The `CLAUDE.md` beside it exists only because Claude Code prefers that filename when both are present, so it holds nothing but the `@AGENTS.md` import line.

## Repository Overview

This is a personal dotfiles repository containing configuration files and utilities for a macOS development environment. The repository uses [chezmoi](https://www.chezmoi.io/) for dotfile management and includes configurations for:

- Terminal: Ghostty, Tmux, Starship prompt
- Shell: Zsh (no plugin manager; autosuggestions and syntax highlighting from Homebrew)
- Editor: Neovim (LazyVim)
- Development tools: Git, K9s, Mise, Bat
- Window management: Aerospace, Spaceman
- Personal CLI tools and tmux popup scripts in `dot_local/bin/` (deployed to `~/.local/bin`)

## Key Commands

### chezmoi Workflow
- `chezmoi apply` - Apply dotfiles from source to home directory
- `chezmoi diff` - Preview changes before applying
- `chezmoi edit <file>` - Edit a managed dotfile (e.g. `chezmoi edit ~/.zshrc`)
- `chezmoi add <file>` - Add a new file to chezmoi management
- `chezmoi update` - Pull latest from remote and apply
- `chezmoi doctor` - Check for common issues

### Installation (new machine)
```shell
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply swibrow
```

### Scripts (`~/.local/bin`, on PATH via `.zprofile`)
- `tmux-sesh <connect|window|start>` - sesh/fzf session picker (tmux bindings `s`/`f`)
- `tmux-workspace <claude|dev>` - pick a `~/dev` project, open tmux window with claude/nvim layout (bindings `g`/`d`)
- `tmux-cht`, `tmux-notes`, `tmux-scratch`, `tmux-bins`, `tmux-worktree-claude` - other tmux popup tools
- `brewfile-sync <add|remove> <pkg>...` - add/remove a single Brewfile entry; called automatically by the `brew` wrapper function in `dot_config/zsh/functions/general.zsh`
- `aws-rds-connect` - interactive RDS connection via Secrets Manager (shares `aws-common.sh`)
- `kubelog` - interactive kubectl log tailer
- `keychain-secret` - macOS keychain secret helper
- `wow-addons-sync` - mirror WoW addons from the omarchy VM to the Mac (one-way, deletes extras; `--dry-run` to preview); `--profiles` also copies addon settings, backing up the Mac's to `WTF.bak`
- `mise-secret-set`, `mise-secret-rm`, `mise-secrets-rekey` - age-encrypted secrets in the private mise config; `mise-secrets-scrub` deletes lines with leaked token prefixes from local files
- `claude-work`, `claude-tmux-mark` - Claude Code helpers

AWS profile switching uses the `af` shell function (AWS SSO via the native CLI), role assumption `aws-assume`/`aws-unassume`; see `dot_config/zsh/functions/general.zsh`. EKS/profile/role pickers are fzf-based `aws` CLI aliases in `dot_aws/cli/alias`. Kubernetes helpers (`kclean`, `kdebug`, `kadmin`, etc.) live in `dot_config/zsh/functions/kubectl.zsh`.

### Brewfile Management
- CLI tools go in `mise/config.toml` (global mise config, installed on every profile by `run_onchange_after_03-install-mise-tools.sh.tmpl`), not the Brewfiles. Prefer a registry name, then `github:`/`aqua:`/`go:`/`pipx:`/`npm:` backends. Homebrew keeps only libraries, services/databases, system plumbing (zsh, git, gnupg, coreutils), tools without macOS+Linux release binaries, and casks.
- `brew install` / `brew uninstall` are wrapped in zsh and mirrored into the Brewfiles by `brewfile-sync`, so a later `brew bundle` cannot resurrect something you removed. New entries are copied verbatim from `brew bundle dump` and routed: work taps -> private Brewfile, casks -> `Brewfile.macos`, rest -> `Brewfile`. Only interactive zsh is wrapped; after installing from a script, run `brewfile-sync add <pkg>` by hand.
- The Brewfiles live at `homebrew/Brewfile` and `homebrew/Brewfile.macos` in the source dir, `.chezmoiignore`d so chezmoi does not deploy them. `~/.config/homebrew/*` are symlinks back to them (`dot_config/homebrew/symlink_Brewfile*.tmpl`) and `HOMEBREW_BUNDLE_FILE` points there, so every `brew bundle` subcommand reads and writes the repo directly.
- When regenerating a Brewfile, always use `--no-vscode` to exclude VS Code extensions:
  ```shell
  brew bundle dump --force --no-vscode
  ```
- The Brewfiles are auto-installed by chezmoi via `.chezmoiscripts/run_onchange_before_02-install-brewfile.sh.tmpl`, which passes `--no-upgrade` so an apply never upgrades packages behind your back
- A dump re-adds the work tap and its formulae. This repo is public: move those lines back into `~/.config/dotfiles-private/Brewfile` before committing.

## Private Layer

This repo is public. Two things must not land here: secret env values, and strings naming the employer, its GitHub orgs, its domains, or the work email inside absolute paths. The current list of those strings is `work_orgs` plus `private_strings` in `~/.config/dotfiles-private/work.zsh`: check a change against it before committing. Everything else (tool config, aliases, completions) stays public even if it is only useful at work.

The excluded content lives in a private repo cloned to `~/.config/dotfiles-private` by `.chezmoiexternal.yaml`: `mise.toml` (age-encrypted secrets, symlinked into `~/.config/mise/conf.d/`), `work.zsh` (`work_orgs`, `GH_DEFAULT_ORG`, `private_strings`; sourced by `.zshrc`, `browser-open` and the pre-push hook), `finicky-work.js` (inlined by `dot_finicky.js.tmpl`), `claude_work/CLAUDE.md` and `claude_work/settings.json` (symlinked into `~/.claude_work/`), `Brewfile`. Public config must degrade gracefully when it is absent. Use `$HOME` or `{{ .chezmoi.homeDir }}` rather than absolute `/Users/...` paths.

## Git

- Committing and pushing straight to `main` is pre-approved in this repo: no need to ask or open a PR.
- The `pre-push` hook (`.githooks/check-push`, wired through `.pre-commit-config.yaml`) runs trufflehog over the pushed commits and rejects any added line containing a `work.zsh` private string. Never bypass it with `--no-verify`; if it fires, fix or drop the offending commit before pushing again.
- A fresh clone needs `pre-commit install` for the hook to run; `run_once_after_09-install-git-hooks.sh.tmpl` does that for the chezmoi clone.
- Write GitHub issue and PR numbers as clickable links, e.g. [#12](https://github.com/swibrow/dotfiles/pull/12), never a bare `#12`.

## Architecture Notes

- Uses chezmoi for dotfile management; source files use `dot_` prefix conventions
- `dot_*` directories/files map to `.*` in home directory
- `executable_*` prefix ensures files are set executable on apply
- `private_*` prefix sets `0600` permissions
- `*.tmpl` files are processed as Go templates with chezmoi data
- `.chezmoiscripts/` contains run scripts (Homebrew install, brew bundle, etc.)
- omarchy (the `arch` profile, a KubeVirt desktop VM in home-ops): `omarchy/` holds the hand-tuned `monitors.lua`, `hyprland.lua` (tiles the Battle.net launcher omarchy floats), `shell.json` (idle lock pushed out to ~23 days, since `0` locks immediately), `sunshine.conf` and `apps.json` (Moonlight app list, incl. Battle.net), deployed as symlinks so omarchy's and Sunshine's own UIs write into the repo. `run_onchange_after_08-omarchy-sunshine.sh.tmpl` replaces omarchy's Sunshine, built without CUDA, with LizardByte's release and pins it with `IgnorePkg`; bump `version` there to upgrade
- `.chezmoiexternal.yaml` manages external dependencies (TPM for tmux)
- `.chezmoi.yaml.tmpl` prompts for user-specific data (email, GPG key) and resolves the active machine `profile` (`osx` on macOS, always; prompted on other OSes, defaulting to `arch` on Arch Linux and derivatives such as omarchy and `linux-dev` elsewhere; `arch` installs no Homebrew). `.profile` gates which packages (Brewfile vs Brewfile.macos) and macOS-only app configs get installed (see `.chezmoiignore`)
- Secrets stored in macOS login keychain (service=`env`, account=VAR_NAME); managed via `keychain-secret` helper and read by mise `exec()` with `cache_key`. Alternatively age-encrypted inline in the mise config via `mise-secret-set` / `mise-secret-rm` (key at `~/.config/mise/age.txt`, not chezmoi-managed)
- AWS credentials managed via AWS SSO (`aws sso login`); profile switching via the `af` function
- Terraform backend uses account-specific S3 bucket naming (`tf-state-{account-id}`)
