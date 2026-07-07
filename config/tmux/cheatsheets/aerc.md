═══════════════════════════════════════════
                A E R C
═══════════════════════════════════════════
# aerc email cheatsheet

## Global
  ?                show help / keybindings inside aerc
  :                command prompt (e.g. :quit, :next-folder)
  q                quit
  Ctrl-l           refresh / redraw screen
  Ctrl-p / Ctrl-n  previous / next account tab
  Ctrl-t           new account tab

## Folder pane / sidebar
  Ctrl-o           toggle sidebar focus
  g                go to folder by name
  Enter            open folder

## Message list
  j / k            next / previous message
  J / K            next / previous unread
  g / G            top / bottom of list
  Ctrl-d / Ctrl-u  half page down / up
  Enter            open message
  Space            select/toggle mark
  /  ?             search forward / back
  n / N            next / prev search match
  D                delete message
  A                archive
  T                trash
  S                mark as spam
  !                toggle unread
  *                flag / star
  c                compose new
  r                reply
  R                reply all
  f                forward
  m                move to folder
  $                pipe / open in external command

## Message view
  J / K            next / prev message in list
  J / K (in body)  page down / up
  H                toggle headers
  o                open URL or attachment in body
  s                save attachment
  v                view raw source
  q                close message tab

## Compose mode
  Tab              switch field (To, Cc, Subject, Body)
  Ctrl-s           send (or :send)
  :postpone        save draft
  :abort           discard draft
  :attach <path>   attach file
  :detach          remove attachment
  Ctrl-x           open body in $EDITOR

## Common :commands
  :quit                exit aerc
  :reload-config       reload aerc.conf without restart
  :next-folder         next folder
  :prev-folder         previous folder
  :cf <folder>         change folder
  :search <term>       search current folder
  :filter <term>       filter list view
  :clear               clear search/filter
  :move <folder>       move selected message
  :copy <folder>       copy selected message
  :pipe <cmd>          pipe selected message to external command
  :open                open attachment with system handler

## Account / connection
  :connect             reconnect IMAP if dropped
  :check-mail          fetch new mail now
