# skills-kit

My Claude Code skill kit: a small set of skills I use in every project. Fewer, sharper skills over a big pile.

## Skills

| Skill | Category | What it does |
|---|---|---|
| [quiet-ui-taste](skills/design/quiet-ui-taste) | design | Calm, premium product UI: tokens, motion, components, states, a11y, anti-slop audit (5 reference files) |
| [grill-me](skills/pipeline/grill-me) | pipeline | One-question-at-a-time interview with recommended answers |
| [spec-from-idea](skills/pipeline/spec-from-idea) | pipeline | Idea + decisions → ≤2-page `docs/SPEC.md` with cut line |
| [design-from-reference](skills/pipeline/design-from-reference) | pipeline | Reference images → `DESIGN.md` tokens/components, screenshot-compare loop |
| [ticket-ledger](skills/pipeline/ticket-ledger) | pipeline | Vertical-slice tickets + `STATE.md` ledger for fresh agents |
| [ticket-run](skills/pipeline/ticket-run) | pipeline | One ticket per session/subagent, context hygiene, orchestrator mode |
| [verify-ticket](skills/pipeline/verify-ticket) | pipeline | Manual test pack, review pass, bugs → tickets |
| [branch-per-feature](skills/workflow/branch-per-feature) | workflow | Branch per update, `--no-ff` merge to main |
| [commit-and-changelog](skills/workflow/commit-and-changelog) | workflow | Commit per major change, keep CHANGELOG |
| [terse-report](skills/workflow/terse-report) | workflow | Short, outcome-first reports |
| [skill-vetting](skills/workflow/skill-vetting) | workflow | Licence/read/overlap check before adding a skill |

The full idea-to-ship loop is in [WORKFLOW.md](WORKFLOW.md).

Third-party skills I use but don't copy are listed in [third-party.md](third-party.md).

## Install

```sh
git clone https://github.com/Proxyy587/skills-kit && cd skills-kit
./install.sh        # symlinks into ~/.claude/skills; edits in the repo apply immediately
```

## Add a skill

Create `skills/<category>/<name>/SKILL.md` with `name` and `description` frontmatter, then run `./install.sh`.

## Provenance
`quiet-ui-taste` distils design principles from studying several well-made products plus Anthropic's `frontend-design` and the open-source taste skills, all rewritten in original words. No code or text copied from licence-restricted sources. Comparison in [third-party.md](third-party.md).
