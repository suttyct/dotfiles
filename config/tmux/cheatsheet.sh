#!/usr/bin/env bash
# Cheatsheet popup launcher — fzf with live preview as "tabs"
set -uo pipefail

CHEAT_DIR="${HOME}/.config/tmux/cheatsheets"

# Pretty preview command — bat if installed, else cat. {} is the topic name.
# FULL view (on Enter) uses bat's built-in pager so colors are preserved.
if command -v bat >/dev/null 2>&1; then
  PREVIEW="bat --style=plain --color=always --language=markdown ${CHEAT_DIR}/{}.md"
  FULL="bat --paging=always --style=plain --color=always --language=markdown ${CHEAT_DIR}/{}.md"
else
  PREVIEW="cat ${CHEAT_DIR}/{}.md"
  FULL="less -R ${CHEAT_DIR}/{}.md"
fi

# List topic names (filenames without .md), pipe through fzf with live preview.
ls "$CHEAT_DIR"/*.md 2>/dev/null \
  | xargs -n1 basename \
  | sed 's/\.md$//' \
  | fzf \
      --height=100% \
      --layout=reverse \
      --prompt='cheat > ' \
      --header='j/k topic | C-d/C-u preview half-page | g/G top/bottom | enter open full | esc close' \
      --preview="$PREVIEW" \
      --preview-window='top,75%,wrap' \
      --bind="enter:execute($FULL)" \
      --bind='j:down,k:up' \
      --bind='ctrl-d:preview-half-page-down,ctrl-u:preview-half-page-up' \
      --bind='ctrl-f:preview-page-down,ctrl-b:preview-page-up' \
      --bind='g:first,G:last' \
      --bind='ctrl-n:down,ctrl-p:up' \
      --border
