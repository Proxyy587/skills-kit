---
name: branch-per-feature
description: Git workflow for major changes. One branch per update, one commit per task, push, then merge into main with --no-ff and push. Use when starting or finishing a feature, refactor or major fix in a git repo.
---

# Branch per feature

1. Before a major change: `git switch main && git pull`, then `git switch -c <type>/<topic>` (`feat/`, `fix/`, `refactor/`, `docs/`).
2. One commit per task, conventional style (`feat(scope): ...`). Don't batch unrelated work.
3. Push the branch: `git push -u origin <branch>`.
4. When done and checks pass: `git switch main && git merge --no-ff <branch> && git push`.
5. Never force-push `main`. Never rewrite pushed history without being asked.

Ask before pushing if the remote or branch is unclear. Minor edits (typos, one-liners) may go straight on the current branch.
