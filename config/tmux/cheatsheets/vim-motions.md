═══════════════════════════════════════════
          V I M   M O T I O N S
═══════════════════════════════════════════
# vim motions cheatsheet

The grammar: [count] operator [count] motion/text-object
Example: 3dw = delete 3 words. ci" = change inside quotes.

## Modes
  Esc  / Ctrl-[       back to NORMAL mode (from anywhere)
  i / I               INSERT before cursor / at line start (first non-blank)
  a / A               INSERT after cursor  / at line end
  o / O               new line BELOW / ABOVE and INSERT
  s / S               substitute char     / whole line and INSERT
  v / V               VISUAL char         / line
  Ctrl-v              VISUAL block (rectangular)
  R                   REPLACE mode (overtype)
  :                   COMMAND-line mode
  gi                  jump to last insert position and enter INSERT
  gv                  reselect last VISUAL selection

## Cursor — characters & lines
  h j k l             left  / down / up / right
  0                   start of LINE (column 0)
  ^                   first NON-BLANK of line
  $                   end of LINE
  g_                  last non-blank of line
  |                   column 1 (or Nl for column N)
  gj / gk             down/up by VISUAL line (wrapped lines)
  Enter / -           first non-blank of next / prev line

## Cursor — words
  w / W               next word start            (W = WORD, whitespace-sep)
  b / B               prev word start
  e / E               end of current/next word
  ge / gE             end of PREVIOUS word

  word  = letters/digits/_   (so foo-bar is THREE words: foo, -, bar)
  WORD  = anything non-blank (foo-bar is ONE WORD)

## Cursor — within a line
  f<char>             find next <char> on line
  F<char>             find PREV <char> on line
  t<char>             till before next <char>
  T<char>             till after  prev <char>
  ;                   repeat last f/F/t/T forward
  ,                   repeat last f/F/t/T backward

## Cursor — file scope
  gg                  first line
  G                   last line
  <N>G  or  :<N>      go to line N
  %                   matching bracket/paren/brace
  H / M / L           top / middle / bottom of SCREEN
  Ctrl-o              jump BACK in jump list
  Ctrl-i  (or Tab)    jump FORWARD in jump list
  ``                  back to position before last jump
  '.                  last edit position
  '<                  start of last VISUAL selection
  '>                  end   of last VISUAL selection

## Scrolling (without moving cursor in text)
  Ctrl-d              half page DOWN
  Ctrl-u              half page UP
  Ctrl-f              full page DOWN
  Ctrl-b              full page UP
  Ctrl-e / Ctrl-y     scroll viewport 1 line down / up
  zz                  center current line on screen
  zt                  current line to TOP of screen
  zb                  current line to BOTTOM of screen

## Operators (combine with motion or text object)
  d                   DELETE (also cuts to register)
  c                   CHANGE (delete then enter INSERT)
  y                   YANK (copy)
  =                   auto-indent
  >                   shift right (indent)
  <                   shift left  (outdent)
  gu / gU             lowercase / UPPERCASE
  ~                   toggle case (operator: g~)
  gq                  reformat (wrap)
  !                   filter through external command

## Text objects (use after an operator)
  iw / aw             INNER / AROUND word
  iW / aW             INNER / AROUND WORD
  is / as             sentence
  ip / ap             paragraph
  i" i' i`            inside quotes  (a" includes the quotes)
  i( i) i{ i} i[ i]   inside brackets
  ib                  inside ( ) — alias of i)
  iB                  inside { } — alias of i}
  it / at             inside / around HTML/XML TAG
  i< / a<             inside / around < >

## Common combos
  dw                  delete to next word
  diw                 delete inner word (word under cursor)
  daw                 delete a word + surrounding space
  cw                  change to end of word
  ciw                 change inner word
  ci"                 change inside quotes
  ca{                 change around braces
  yy / Y              yank current line (Y = yy in vim defaults)
  dd                  delete current line
  cc                  change current line
  d$ / D              delete to END of line
  c$ / C              change to END of line
  y$                  yank to END of line
  d0                  delete to START of line
  d^                  delete to first non-blank
  dG                  delete to END of file
  dgg                 delete to START of file
  >>                  indent current line
  <<                  outdent current line
  ==                  auto-indent current line
  =ap                 auto-indent paragraph

## Yank / paste / registers
  yy                  yank line
  yw                  yank word
  p                   paste AFTER cursor / line
  P                   paste BEFORE cursor / line
  ]p / [p             paste with auto-indent
  "ay  /  "ap         yank/paste using register `a`  (any letter)
  "0p                 paste last YANK (not last delete — useful!)
  "+y  / "+p          yank/paste from SYSTEM clipboard
  "*y  / "*p          yank/paste from selection clipboard (Linux)
  :reg                show all registers

## Delete / replace single chars
  x                   delete char under cursor
  X                   delete char BEFORE cursor
  r<char>             replace single char with <char>, stay in NORMAL
  R                   enter REPLACE mode (overtype)
  ~                   toggle case of char under cursor

## Search & substitute
  /pattern            search forward
  ?pattern            search backward
  n / N               next / prev match (same direction)
  * / #               search WORD under cursor forward / backward
  g* / g#             same but partial match
  :%s/foo/bar/g       replace all in file
  :%s/foo/bar/gc      replace with confirmation
  :s/foo/bar/g        replace on current line
  :'<,'>s/foo/bar/g   replace in last VISUAL selection
  :noh                clear search highlight

## Undo / redo / repeat
  u                   undo
  Ctrl-r              redo
  U                   undo all changes on current LINE
  .                   REPEAT last change (the dot — most powerful key)
  q<a> ... q          record macro into register a
  @a                  play macro a
  @@                  replay last macro
  <N>@a               play macro a N times

## Marks
  m<char>             set mark at cursor (a-z local, A-Z global across files)
  `a                  jump to mark a (exact position)
  'a                  jump to mark a (line start)
  ``                  jump to position before last jump
  ''                  jump to line  before last jump
  :marks              list all marks

## Visual mode
  v                   VISUAL char
  V                   VISUAL line
  Ctrl-v              VISUAL block (column)
  o                   toggle cursor end of selection
  O                   (block) toggle cursor corner
  gv                  reselect last selection
  >                   indent selection
  <                   outdent selection
  =                   auto-indent selection
  ~                   toggle case
  u / U               lowercase / UPPERCASE selection
  y                   yank selection
  d / x               delete selection
  c                   change selection (enter INSERT)
  J                   join lines (selection or current+below)

## Visual block tricks
  Ctrl-v  + I<text><Esc>     insert TEXT at start of every line in block
  Ctrl-v  + A<text><Esc>     append TEXT at end of every line in block
  Ctrl-v  + c<text><Esc>     replace block contents on every line

## Counts (multipliers)
  5j                  down 5 lines
  3dw                 delete 3 words
  10>>                indent 10 lines
  2ci"                change inside the SECOND quotes ahead

## Insert mode (handy in-mode keys)
  Ctrl-w              delete previous WORD
  Ctrl-u              delete to start of line
  Ctrl-h              backspace (delete prev char)
  Ctrl-t / Ctrl-d     indent / outdent current line
  Ctrl-r <reg>        paste register contents (e.g. Ctrl-r " for last yank)
  Ctrl-o <cmd>        run ONE normal-mode command, then back to INSERT
  Ctrl-n / Ctrl-p     completion next / prev
  Ctrl-x Ctrl-f       complete filename
  Ctrl-x Ctrl-o       LSP / omni completion

## Misc power moves
  J                   join line below to current (one space between)
  gJ                  join WITHOUT adding space
  &                   repeat last :s substitution on this line
  ga                  show char code under cursor
  Ctrl-g              show file info / line position
  ZZ                  save and quit
  ZQ                  quit without saving
  K                   look up word (LSP hover in LazyVim)
  gx                  open URL/path under cursor in browser/system

## The mental model
  - Verbs (d c y =) + Nouns (w $ ip i") = sentences
  - Counts multiply the noun: 3dw deletes 3 words
  - `.` repeats the LAST change — chain it after a small edit
  - Insert mode should be brief — return to NORMAL with Esc, then move
