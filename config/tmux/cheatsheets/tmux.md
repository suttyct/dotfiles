═══════════════════════════════════════════
                T M U X
═══════════════════════════════════════════
# tmux cheatsheet

Prefix = C-b (default)

## Sessions
  prefix + S          sessionx popup (your custom binding)
  prefix + d          detach
  prefix + $          rename session
  tmux ls             list sessions
  tmux a -t <name>    attach to session

## Windows
  prefix + c          new window
  prefix + ,          rename window
  prefix + &          kill window
  prefix + n / p      next / prev window
  prefix + 0..9       jump to window N
  prefix + w          interactive window picker
  prefix + f          find window by name

## Panes
  prefix + %          split vertical (left|right)
  prefix + "          split horizontal (top/bottom)
  prefix + arrow      move between panes
  prefix + z          zoom toggle
  prefix + x          kill pane
  prefix + {  /  }    swap pane left / right
  prefix + space      cycle layouts
  prefix + !          break pane into new window

## Copy mode (vi keys)
  prefix + [          enter copy mode
  v                   start selection
  y                   yank to system clipboard (tmux-yank)
  q                   quit copy mode
  /  ?                search forward / back
  prefix + ]          paste

## Your custom bindings
  prefix + g          floax floating scratch terminal
  prefix + S          sessionx session switcher
  prefix + ?          this cheatsheet

## Plugin tricks
  prefix + u          tmux-fzf-url   (open URLs from screen)
  prefix + space (in thumbs)         tmux-thumbs  hint-jump copy
  prefix + Ctrl-s     resurrect save
  prefix + Ctrl-r     resurrect restore
