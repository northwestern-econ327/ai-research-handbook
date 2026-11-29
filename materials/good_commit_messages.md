# Writing good commit messages

Your commit messages are a research log. Future you will read them when you're trying to remember why you changed something. Your research partners will read them when they're trying to understand what you did. The teaching team may read them when reviewing your replication code.

Make them count.

---

## The template

```
[Action verb] [what changed] [why, if not obvious]
```

Start with a verb. Be specific about what changed. Add context if someone reading just the message wouldn't understand the purpose.

---

## Bad vs. good commit messages

### Bad messages

| Message | Why it's bad |
|---|---|
| `update` | Update what? Which file? Why? |
| `changes` | This says nothing. |
| `fixed stuff` | What stuff? What was broken? |
| `final` | It's never final. |
| `final v2` | Proof that it wasn't. |
| `asdfg` | You'll regret this. |
| `WIP` | Acceptable as a temporary save, but avoid using it for completed work. |

### Good messages

| Message | Why it works |
|---|---|
| `Construct household consumption variable for Ghana` | Clear action, specific variable and country. |
| `Fix merge error: duplicate household IDs in round 2` | Identifies the bug, location and action. |
| `Add district fixed effects to main regression specification` | Specific about which specification changed and what was added. |
| `Exclude missing earnings from Nigeria wage analysis` | Documents the sample restriction and affected analysis. |
| `Harmonise education categories across Ghana and Uganda` | Identifies the variables and countries being compared. |
| `Add robustness table: weighted and unweighted estimates` | Clear about what was added and its purpose. |
| `Remove unused helper functions from 01_clean_data.R` | Specific about what was removed and where. |
| `Update DATA.md with survey access instructions` | Clear scope and purpose. |

---

## An example from Economics 327

Imagine you're working on a project comparing agricultural productivity in Ghana and Nigeria. Here is what a clean commit history might look like:

```
f3a21b8  Add comparative agricultural productivity figure
c9e12d4  Document differences in crop measurement
a8b34c1  Calculate weighted average yields for Nigeria
7d2e9f0  Calculate weighted average yields for Ghana
5c1a8b3  Convert harvested quantities to kilograms
2e7d4a6  Convert plot areas to hectares in both countries
1a3b5c7  Add code to import agricultural survey modules
```

Reading from bottom to top, you can reconstruct the entire analysis pipeline. Each commit is a meaningful, recoverable step. If a measurement decision needs to change, you know exactly which commit to look at.

---

## Guidelines

1. **Start with a verb**: Add, Fix, Update, Remove, Refactor, Clean, Merge, Restrict, Drop.
2. **Be specific**: "Fix bug" is useless. "Fix duplicate observations caused by incorrect household merge" is actionable.
3. **Keep the first line under 72 characters**: This is the summary that appears in `git log --oneline`.
4. **If you need more detail, add a body**: Leave a blank line after the summary, then write a longer explanation.

```bash
git commit -m "Convert agricultural plot areas to hectares

Ghana and Nigeria survey modules report plot areas in different
units. Convert both to hectares before comparing crop yields.

Decision documented in RESEARCH_DECISIONS.md."
```

5. **Commit one logical change at a time**: If you fixed a bug AND added a new table, make two commits. This makes your history readable and individual changes easy to undo.
6. **Ask AI for help if needed**: Codex or Claude Code can suggest commit messages, but check that the message accurately describes your changes.

---

## Quick self-test

Before you commit, ask yourself: "If I or one of my research partners read this message in six months with no other context, would we understand what changed and why?"

If the answer is no, rewrite it.

---

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).