═══════════════════════════════════════════
              N U S H E L L
═══════════════════════════════════════════
# nushell cheatsheet

Everything is structured data. Pipes carry tables/records, not text.

## Session
  nu                       start nushell
  exit                     leave nushell
  Ctrl-d                   exit (EOF)
  Ctrl-c                   cancel current command
  Ctrl-l                   clear screen
  Ctrl-r                   atuin history search

## Navigation
  cd <path>                change dir
  cd -                     previous dir
  cd ~ / cd /              home / root
  pwd                      print working dir
  ls                       list (returns a table!)
  ls **/*.md               recursive glob

## Tables / pipelines (the killer feature)
  ls | where size > 10kb              filter
  ls | sort-by modified --reverse     sort
  ls | select name size               pick columns
  ls | reject modified                drop columns
  ls | first 5                        first 5 rows
  ls | last 5                         last 5 rows
  ls | length                         row count
  ls | get name                       extract column as list
  ls | where type == file | get name  chained
  open data.json | get users.0.email  drill into JSON

## Inspect
  describe <value>         show the type
  $env | columns           list env var names
  $env.PATH | split row :  split PATH into a list
  help <command>           help text
  help commands            list all builtins

## Files
  open file.txt            read text
  open data.json           parses JSON automatically
  open data.toml           parses TOML
  open data.csv            parses CSV into a table
  save file.txt            write pipeline to file (errors if exists)
  save -f file.txt         force overwrite
  "hello" | save out.txt   write a string
  mv src dst               move/rename
  cp src dst               copy
  cp -r src dst            recursive copy
  rm file                  delete (uses trash by default if available)
  rm -rf dir               recursive force delete
  mkdir new/folder         create dir(s)
  touch file               create empty file

## Strings
  "abc" | str upcase                          ABC
  "abc def" | split row " "                   ["abc", "def"]
  "abc" | str length                          3
  "hello world" | str replace "world" "nu"    hello nu
  "foo.bar" | str contains "bar"              true

## Numbers / math
  10 + 5            15
  10 mod 3          1
  2 ** 10           1024
  1kb + 500b        2-style units supported (b, kb, mb, gb, tb, kib, mib...)
  ls | get size | math sum                    total size
  ls | get size | math avg                    average

## Variables
  let x = 42                     immutable local
  mut y = 10                     mutable local
  $y = $y + 1                    reassign mut
  const z = "compile-time"       compile-time const
  $env.MY_VAR = "value"          set env var

## Custom commands (functions)
  def greet [name: string] { $"Hello ($name)!" }
  greet "Craig"                  -> Hello Craig!

  def --env enter-proj [path: path] { cd $path }    # --env to mutate env

## Aliases
  alias ll = ls -la
  alias ga = git add

## Closures and each
  [1 2 3] | each {|n| $n * 2 }            [2, 4, 6]
  ls | each {|f| $"file: ($f.name)" }
  [a b c] | enumerate | each {|x| $"($x.index): ($x.item)" }

## Conditionals
  if $x > 5 { "big" } else { "small" }
  match $color {
    "red"   => "stop"
    "green" => "go"
    _       => "what?"
  }

## Strings <-> data
  "1,2,3" | split row "," | each { into int }     ["1","2","3"] -> [1,2,3]
  {a: 1, b: 2} | to json                          JSON string
  '{"a": 1}' | from json                          record

## Running external commands
  ^git status              prefix with ^ to force external (when collision)
  git status               works directly too
  ls | grep foo            mixing builtins with external

## Config
  $nu.config-path          path to config.nu
  $nu.env-path             path to env.nu (older versions)
  config nu                open config.nu in $EDITOR
  config env               open env.nu

## Plugins
  plugin add ~/.cargo/bin/nu_plugin_X     register
  plugin list                              show registered
  plugin use X                             load in current scope

## Background jobs
  job spawn { sleep 5sec; "done" }         spawn closure
  job list                                  see running jobs
  job kill <id>                             stop one

## Misc handy
  date now                                  current datetime
  random uuid                               new UUID
  http get https://api.com/data | get items GET + drill
  whoami                                    you, externally
  which nu                                  resolve a command
  history | length                          how many commands ran

## Differences from bash that will bite you
  $var       references a variable. ${} interpolation does NOT exist; use $"..."
  $"x=($x)"  string interpolation
  &&  ||     are `and` `or` in nu, but `;` separates commands; use `try/catch`
  if/else    is an expression, returns a value
  for        exists but `each` is the idiomatic way
  ~          expanded only at start of paths
  `*`        glob — but only in commands that take globs (cp, mv, rm, ls)
