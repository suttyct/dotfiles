═══════════════════════════════════════════
              N E O V I M
═══════════════════════════════════════════
# Neovim / LazyVim cheatsheet

Leader = <Space>

## The killer key
  <Space>             which-key popup — shows EVERY leader mapping live.
                      When in doubt, hit space and read.

## Files / buffers (LazyVim — the top bufferline)
  <leader> <space>    find files (Telescope)
  <leader> ff         find files
  <leader> fg         live grep
  <leader> fb         buffers
  <leader> fr         recent files
  <leader> e          file explorer (neo-tree)
  H / L               prev / next buffer (bufferline)
  <leader> bd         delete buffer (keep window)
  <leader> bD         delete buffer AND close window
  <leader> bo         close all buffers except current
  <leader> bp         pin buffer

## Tab pages (real `:tabnew` tabs — different from bufferline)
  :tabnew / :tabedit  open new tab
  gt                  next tab
  gT                  previous tab
  Ngt                 jump to tab N (e.g. 2gt)
  :tabclose           close current tab
  :tabonly            close all other tabs

## Windows / splits (neo-tree counts as a window!)
  <C-w> s / v         split horiz / vert
  <C-w> h j k l       move LEFT / DOWN / UP / RIGHT between splits
  <C-w> w             cycle through all windows
  <C-w> p             jump to PREVIOUS window (toggle two-way)
  <C-w> q             close window
  <C-w> =             equalize sizes
  <C-w> _ / |         maximize height / width
  <leader> w          window submenu
  Tip: after opening a file from neo-tree, use <C-w> h to jump back.

## Code / LSP
  gd                  go to definition
  gr                  references
  gI                  implementation
  K                   hover docs
  <leader> ca         code action
  <leader> cr         rename symbol
  <leader> cf         format
  ]d  /  [d           next / prev diagnostic
  <leader> xx         diagnostics list (Trouble)

## Search & replace
  /  ?                search fwd / back
  *  #                search word under cursor
  n / N               next / prev match
  <leader> sr         search & replace (Spectre)
  :%s/foo/bar/g       project-wide on current buffer

## Edit moves
  <leader> /          comment toggle
  gcc                 comment line
  gc<motion>          comment motion
  <  >  (visual)      indent / outdent
  J / K (visual)      move line down / up

## Git (LazyVim + gitsigns)
  <leader> gg         lazygit
  <leader> gb         git blame line
  ]h  /  [h           next / prev hunk
  <leader> ghs        stage hunk
  <leader> ghr        reset hunk

## Sessions / projects
  <leader> qs         restore session
  <leader> ql         restore last session
  <leader> qd         do not save current session

## Shell filter / pipe selection through external command
  (select text with V or vip first, then press :)
  :'<,'>!fabric-ai -p fix_typos          fix spelling + grammar in place
  :'<,'>!fabric-ai -p humanize           remove AI-sounding language in place
  :'<,'>!fabric-ai -p improve_writing    improve clarity + style in place
  :'<,'>!fabric-ai -p fix_typos | fabric-ai -p humanize   both at once
  :'<,'>w !fabric-ai -p fix_typos        PREVIEW only (no buffer change)
  u                                      undo if you don't like the result
  Tip: vip selects current paragraph instantly before piping.

## Misc
  <leader> l          Lazy plugin manager
  <leader> cm         Mason (LSP installer)
  <leader> uC         pick colorscheme
  <C-/>               toggle terminal
