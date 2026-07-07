# dotfiles

My personal dev environment config — ghostty, tmux, neovim, and everything else under `~/.config/`.

## What's included

- **ghostty** — terminal emulator config and shaders
- **tmux** — config, plugins (managed by TPM), cheatsheets
- **neovim** — LazyVim-based config
- **nushell** — shell config
- **starship** — prompt config
- **atuin** — shell history config
- **gh** — GitHub CLI config
- **git** — git config
- **fabric** — AI tool config (tokens not included — see below)
- Everything else under `~/.config/`

## New machine setup

```bash
git clone https://github.com/suttyct/dotfiles.git ~/dotfiles
cd ~/dotfiles
claude
```

Claude reads `CLAUDE.md` automatically and installs all tools, sets up symlinks, and prints
a post-install checklist. Requires [Claude Code](https://claude.ai/code) to be installed.

**Manual alternative** (without Claude Code):

```bash
./install.sh
```

Then install tools listed in `CLAUDE.md` manually.

## What's not included

- `config/fabric/.env` — contains live API tokens, gitignored. Copy `.env.example` and fill in your values.
- `config/tmux/plugins/` — managed by [TPM](https://github.com/tmux-plugins/tpm), installed on first tmux launch.
