# The workflow: idea → shipped

Four cycles, each ending in a **file**, so no cycle depends on chat history.

```
RESEARCH            DESIGN                  IMPLEMENT                      TEST + REVIEW
grill-me        →   design-from-reference → ticket-ledger → ticket-run →   verify-ticket
spec-from-idea      (refs → DESIGN.md)      (STATE.md +     (1 ticket =    (manual pack,
(docs/SPEC.md)                               tickets/)       1 fresh ctx)   review, bugs→tickets)
```

| Cycle | Skill | Produces |
|---|---|---|
| Research | `grill-me` → `spec-from-idea` | `docs/decisions.md`, `docs/SPEC.md` |
| Design | `design-from-reference` (+ `quiet-ui-taste`) | `docs/DESIGN.md`, `design/refs/*` |
| Implement | `ticket-ledger` → `ticket-run` | `docs/STATE.md`, `docs/tickets/T-XX-*.md`, commits |
| Test/review | `verify-ticket` | `docs/tests/T-XX.md`, review findings, bug tickets |
Supporting: `branch-per-feature`, `commit-and-changelog`, `terse-report`, `skill-vetting`.

## Session rhythm
1. New idea → `/grill-me`. Save decisions.
2. `/spec-from-idea`. You review only the cut line and risks.
3. UI? Drop refs in `design/refs/`, `/design-from-reference`.
4. `/ticket-ledger`. Review T-00 and the first two slices.
5. Per ticket: **fresh session** → "read docs/STATE.md and do the next ticket" (`ticket-run`). When it reports done: `/clear`.
6. You test with `docs/tests/T-XX.md`; paste failures in the "Report back" format.
7. Repeat. Use orchestrator mode ("run the board") once the first few tickets prove the plan.

## Where the old workflow leaked
- **Chat as storage.** Enhanced prompts pasted between ChatGPT and Claude drift. Spec and ledger files are the one source of truth.
- **Brainstorming without pushback.** Expanding an idea adds features; grilling cuts them. Decide the cut line first.
- **Long sessions.** Context fills because one session does plan + build + debug. One ticket per session, handoff note, `/clear`.
- **FE and BE rules contradicting** ("vertical slice" yet "never mix FE/BE"): fixed with contract-first tickets.
- **Design by memory of an image.** Convert images to a spec with tokens, then screenshot-compare.
- **Testing only at the end.** Acceptance criteria and manual steps are written *with* the ticket, not after.
- **Same agent reviews its own work.** Use a fresh reviewer.

## Context-saving habits
`/clear` between tickets · `/compact focus on <ticket>` if you must continue · keep CLAUDE.md under ~40 lines pointing to STATE.md · don't paste logs/images repeatedly (give paths) · let subagents do broad searches · commit per ticket so state is in git.
