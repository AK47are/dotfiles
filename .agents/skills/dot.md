---
name: dot
description: Commit dotfiles (bare repo) via the commit skill with a custom git command.
disable-model-invocation: true
---

Load the `commit` skill, but replace `git` with `git --git-dir ~/.cfg --work-tree ~`.
