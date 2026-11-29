# Third-party design skills: what I compared

Not vendored. Install from source after checking the licence (`skills/workflow/skill-vetting`).

| Skill | Licence | Best for | Verdict |
|---|---|---|---|
| **quiet-ui-taste** (this repo) | MIT | Product/app UI craft: tokens, states, motion, touch, audit loop | **Primary for app UI** |
| frontend-design (Anthropic) | Apache-2.0 | Marketing/brand pages with a point of view; short, strong anti-"AI tell" list | **Keep** for landing pages; pair with quiet-ui-taste |
| taste-skill v2 (`design-taste-frontend`, Leonxlnx) | MIT | Award-style landing pages; draws researched directions via scripts + real-browser inspector | Optional. Heavy (Node 22 + Chrome scripts, ~7k words); use only for big page builds |
| design-taste-frontend (older 12k-word variant), v1, gpt-taste, stitch-design-taste | various | Dial-based, prescriptive (forced asymmetry, bento, "perpetual micro-motion", GSAP) | **Skip.** Rules clash with calm product UI (idle loops, forced layout variance) and overlap each other |
| firecrawl (all ~30) | Firecrawl | Web scraping/search | Not installed globally. Install per project when needed (sources stay in `~/.agents/skills`); e.g. clarity-v4 uses Firecrawl in app code and has its own project skill |
| skill-creator, code-review, simplify | Anthropic / built in | Authoring and reviewing | Keep |

Rejected: Hallmark.

## Why not more design skills
Overlapping design skills give conflicting instructions (e.g. "no idle motion" vs "perpetual micro-animation"), which is where hallucinated, inconsistent UI comes from. One product-UI skill + one brand-page skill covers it.
