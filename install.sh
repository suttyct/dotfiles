#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$DOTFILES_DIR/config"
CONFIG_DEST="$HOME/.config"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

ok()   { echo -e "${GREEN}[✓]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }

mkdir -p "$CONFIG_DEST"

# Symlink each directory under dotfiles/config/
for src in "$CONFIG_SRC"/*/; do
    [[ -d "$src" ]] || continue
    name="$(basename "$src")"
    dest="$CONFIG_DEST/$name"

    if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
        ok "Already linked: $name"
        continue
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        mv "$dest" "${dest}.bak"
        warn "Backed up $name → ${name}.bak"
    fi

    ln -s "$src" "$dest"
    ok "Symlinked $name"
done

# Symlink standalone files directly in dotfiles/config/
for src in "$CONFIG_SRC"/*; do
    [[ -f "$src" ]] || continue
    name="$(basename "$src")"
    dest="$CONFIG_DEST/$name"

    if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
        ok "Already linked: $name"
        continue
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        mv "$dest" "${dest}.bak"
        warn "Backed up $name → ${name}.bak"
    fi

    ln -s "$src" "$dest"
    ok "Symlinked $name"
done

# Bootstrap TPM (tmux plugin manager)
TPM_DIR="$CONFIG_SRC/tmux/plugins/tpm"
if [[ ! -d "$TPM_DIR" ]]; then
    git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
    ok "Cloned tpm → tmux/plugins/tpm"
else
    ok "tpm already present"
fi

# Scaffold fabric .env from example if missing
FABRIC_ENV="$CONFIG_DEST/fabric/.env"
FABRIC_EXAMPLE="$CONFIG_SRC/fabric/.env.example"
if [[ ! -f "$FABRIC_ENV" ]]; then
    cp "$FABRIC_EXAMPLE" "$FABRIC_ENV"
    warn "fabric/.env missing — copied .env.example to $FABRIC_ENV"
    warn "Fill in your tokens before using fabric"
fi

echo ""
echo "Done. Post-install steps:"
echo "  1. Fill in ~/.config/fabric/.env with your tokens"
echo "  2. Open tmux and press prefix + I to install plugins"
