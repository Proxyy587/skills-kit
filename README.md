# skills-kit

My Claude Code skill kit: a small set of skills I use in every project. Fewer, sharper skills over a big pile.

## Skills (5 total, on purpose)

| Skill | Loads | What it does |
|---|---|---|
| [quiet-ui-taste](skills/design/quiet-ui-taste) | auto | Calm, premium product UI: tokens, motion, components, states, a11y, anti-slop audit |
| [ship-loop](skills/pipeline/ship-loop) | auto | Idea → spec → design spec → tickets + `STATE.md` → one ticket per session → manual test pack. One skill; phases are reference files read only when needed |
| [work-habits](skills/workflow/work-habits) | auto | Branch per change, commit + CHANGELOG, short reports |
| [grill-me](skills/pipeline/grill-me) | manual `/grill-me` | One-question-at-a-time interview with recommended answers |
| [skill-vetting](skills/workflow/skill-vetting) | manual `/skill-vetting` | Licence/read/overlap check before adding a skill |

### Context budget
Every *auto* skill puts its name + description in context every session (~150 tokens each); the body loads only when triggered, and `references/` files only when read. Manual skills (`disable-model-invocation: true`) cost nothing until you type `/name`. Rule: add a skill only if it can't be a reference file inside an existing one.

The full idea-to-ship loop is in [WORKFLOW.md](WORKFLOW.md).

Third-party skills I use but don't copy are listed in [third-party.md](third-party.md).

## Install (per project)

```sh
git clone https://github.com/Proxyy587/skills-kit ~/Developer/skills-kit
~/Developer/skills-kit/install.sh /path/to/project quiet-ui-taste ship-loop   # chosen skills
~/Developer/skills-kit/install.sh /path/to/project                            # all skills
~/Developer/skills-kit/install.sh --list                                      # what's available
~/Developer/skills-kit/install.sh --global work-habits                        # optional: user-wide
```

Skills are symlinked into `<project>/.claude/skills/`, so repo edits apply immediately. Existing entries are never overwritten.

## Add a skill

Create `skills/<category>/<name>/SKILL.md` with `name` and `description` frontmatter, then run `./install.sh`.

## Provenance
`quiet-ui-taste` distils design principles from studying several well-made products plus Anthropic's `frontend-design` and the open-source taste skills, all rewritten in original words. No code or text copied from licence-restricted sources. Comparison in [third-party.md](third-party.md).
