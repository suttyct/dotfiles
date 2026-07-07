═══════════════════════════════════════════
                 G I T
═══════════════════════════════════════════
# Git cheatsheet

## Inspect
  git status
  git log --oneline --graph --decorate -20
  git diff                       unstaged
  git diff --staged              staged
  git blame <file>
  git show <sha>

## Branches
  git switch <branch>
  git switch -c <branch>         create + switch
  git branch -d <branch>         delete (safe)
  git branch -D <branch>         delete (force)
  git branch --merged
  git fetch --all --prune

## Staging / committing
  git add -p                     interactive hunk stage
  git restore --staged <f>       unstage
  git restore <f>                discard working changes
  git commit -m "msg"
  git commit --amend             rewrite last commit
  git commit --fixup <sha>       fixup for autosquash

## Sync
  git pull --rebase
  git push
  git push -u origin <branch>    first push
  git push --force-with-lease    safer force push

## Rebase / history
  git rebase -i <base>
  git rebase -i --autosquash <base>
  git cherry-pick <sha>
  git revert <sha>
  git reset --soft  HEAD~1       undo last commit, keep changes staged
  git reset --mixed HEAD~1       undo last commit, unstage changes
  git reset --hard  HEAD~1       NUKE last commit (careful)

## Stash
  git stash push -m "msg"
  git stash list
  git stash pop
  git stash show -p stash@{0}

## Recover
  git reflog                     find lost commits
  git fsck --lost-found          find dangling objects
