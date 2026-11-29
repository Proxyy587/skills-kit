---
name: commit-and-changelog
description: Commit after each major change and keep CHANGELOG.md current. Use after finishing a meaningful unit of work in a repo, or when the user asks to commit or log changes.
---

# Commit and changelog

- Commit after each major change, not at the end of the session.
- Message: imperative, `type(scope): summary`, body only for the why.
- Add an entry to `CHANGELOG.md` (Keep a Changelog style, under `Unreleased`: Added / Changed / Fixed) in the same commit.
- Push `main` only when asked.
- Check `git status` and `git diff --staged` first. Stage named files, not `git add -A`, so secrets and build output stay out.
