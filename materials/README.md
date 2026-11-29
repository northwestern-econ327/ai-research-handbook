# Materials

Cheat sheets and curated links for your weekly research projects. Everything here is yours to copy into your group's repository — and see [`templates/`](../templates/README.md) for working versions of the Stata and R config patterns, cleaning/analysis file skeletons, and the `AGENTS.md` and `CLAUDE.md` files for AI coding assistants.

## In this folder

| File | When to use it |
|---|---|
| [Research decisions log](cleaning_decision_log.md) | Every assignment. Log important cleaning, measurement and empirical choices — and let the agent draft the entries: it made the changes, it writes them up, you and your partners review and correct. Documentation gets *cheaper* with an agent, not more burdensome. |
| [Git in VS Code](git_in_vscode.md) | Finding your way around the Source Control panel — pulls, diffs, commits and pushes. |
| [Git cheat sheet](git_cheatsheet.md) | Keep open until the commands are muscle memory (or skip the memorising — see below). |
| [Good commit messages](good_commit_messages.md) | When your history starts reading "stuff", "more stuff", "final". |
| [`econ_gitignore_template`](econ_gitignore_template) | Included in the weekly project template as `.gitignore` — helps keep survey data, personal configuration files and log clutter out of Git. |

Three ways to drive Git, pick whichever sticks:

1. **VS Code's Source Control panel** — the guide above; everything is a button.
2. **[GitHub Desktop](https://desktop.github.com/)** — a friendly standalone app, nothing to memorise.
3. **Ask the agent** — Codex or Claude Code can suggest commit messages and assist with Git; you still review the changes and approve commits and pushes.

## Concepts

Short, economics-native reads from [Thinking with Agents](https://eabeam.github.io/teaching-ai/):

- [Terminal Basics](https://eabeam.github.io/teaching-ai/modules/b1-terminal-basics.html) — what a shell is and why reproducibility runs through it.
- [Git & GitHub Essentials](https://eabeam.github.io/teaching-ai/modules/b2-git-github.html) — version control from zero.
- [AI Code Assistance](https://eabeam.github.io/teaching-ai/modules/c2-code-assistance.html) — when AI-generated code is dangerous.
- [Data Exploration with AI](https://eabeam.github.io/teaching-ai/modules/c3-data-exploration.html) — guardrails for AI + data.

## Survey data

- [LSMS survey catalogue](https://microdata.worldbank.org/index.php/catalog/lsms) — microdata downloads.
- [LSMS programme page](https://www.worldbank.org/en/programs/lsms) — documentation and guidebooks.
- [LSMS team on GitHub](https://github.com/lsms-worldbank) — survey tooling and the harmonised LSMS-ISA agricultural dataset.
- Working in R? The [`nadaverse`](https://cran.r-project.org/package=nadaverse) and [`WBqueryR`](https://github.com/mathiasweidinger/WBqueryR) packages talk to the Microdata Library's catalogue API — good for searching studies and pulling codebooks and file lists programmatically (a nice agent task). Follow the survey-specific access instructions to download the data itself.

For other datasets, including the Ghana Socioeconomic Panel Survey and additional country-specific surveys, see the course syllabus and data access instructions on Canvas.

## Good research code

- Gentzkow & Shapiro, [*Code and Data for the Social Sciences: A Practitioner's Guide*](https://web.stanford.edu/~gentzkow/research/CodeAndData.pdf) — the classic; short and worth reading in full.

## Tools

- [Codex IDE extension docs](https://developers.openai.com/codex/ide)
- [Claude Code in VS Code](https://code.claude.com/docs/en/vs-code)
- [GitHub Student Developer Pack](https://education.github.com/pack)
- [GitHub Desktop](https://desktop.github.com/)
- [Northwestern NUWorkspace](https://nuworkspace.northwestern.edu/) — remote access to statistical software, including Stata.
- [R and RStudio](https://posit.co/download/rstudio-desktop/)

## More

- [Thinking with Agents — resources page](https://eabeam.github.io/teaching-ai/modules/resources.html) — a living, annotated list of apps, academic tools, policies, and privacy notes; maintained beyond this course, so link there rather than here for anything current.
- [Northwestern Guidance on the Use of Generative AI](https://www.it.northwestern.edu/about/policies/guidance-on-the-use-of-generative-ai.html)

---

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).