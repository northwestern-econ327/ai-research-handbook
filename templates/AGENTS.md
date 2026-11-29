# AGENTS.md — house rules for AI agents in this repo

*Template — adapt the specifics to your project, but have this file. Codex reads it automatically when working in your repo; Claude Code accesses it through `CLAUDE.md`. It's how your standards survive delegation.*

## Project

Economics 327: Economic Development in Africa, Northwestern University.

Collaborative Stata or R project analysing the [COUNTRIES, DATASETS, YEARS] surveys for [ASSIGNMENT].

Research partners: [NAMES].

Structure: `code/cleaning/` builds cleaned datasets from raw data; `code/analysis/` is one self-contained file per table or figure, writing to `output/`. Paths come from `00_config.do` or `00_config.R` — never hardcode a path. Raw and cleaned survey data are stored outside the repository.

## Style

- Plain Stata or R. Prefer four clear lines over one clever one.
- Explain unfamiliar commands — students may have limited programming experience.
- Comments explain **why**, not what — cite the questionnaire item, documentation page or reading that justifies a choice.
- Match the naming and layout of existing files in this repo. Use country-specific filenames where appropriate.
- Tables should have clear labels, units and notes, and be readable without opening the code.

## Rules

- **Never** modify original survey data — they are read-only, always.
- **Never** commit survey microdata to GitHub or access restricted data using unauthorised AI tools.
- **Never** impute, drop, winsorize, recode or restrict the sample without explaining the proposed decision and obtaining student approval.
- Report the change in N after any operation that affects the sample.
- **You help keep the log:** after any research decision, draft an entry in `RESEARCH_DECISIONS.md` (what you found, what you did, justification, alternative considered, N impact). Students approve or correct it.
- Never invent variable names or results. Consult the survey documentation.
- Run code when authorised and possible — Stata in batch mode or R using `Rscript`. Inspect the output and report errors honestly. Do not claim that untested code works.
- Don't add dependencies without flagging them; anything required must be documented for replication.
- Students must understand the code and interpret the results themselves. Do not confuse correlation with causation.

## Collaborative research

- Pull the latest changes before starting work. Do not overwrite a partner's code without agreement.
- Review changes and obtain student approval before committing or pushing. Never force-push or silently discard a partner's work.
- When comparing countries, check variable definitions, units, reference periods, sample restrictions and survey design. Never assume variables are comparable because they have similar names.
- Document important harmonisation decisions in `RESEARCH_DECISIONS.md`.

## Bonus rules

*Each of these exists because an agent (or researcher) got it wrong once.*

**Running code**

- Stata may return exit status 0 even when a do-file fails. After a batch run, search the `.log` for error codes such as `r(111);` and inspect the output before reporting success.
- Every script runs on its own: load its configuration, required packages and data. Never write a file that depends on objects left in memory by another analysis script.
- Do not use `capture` in Stata or `suppressWarnings()` in R to conceal substantive errors.

**Data**

- Check unique identifiers before saving or merging datasets (`isid` in Stata; `anyDuplicated()` and missing-ID checks in R).
- After every merge or join, check unmatched observations, sample sizes and the expected relationship. Never use `merge m:m` or `merge ..., force` in Stata.
- Stata's `egen rowtotal()` and R's `rowSums(..., na.rm = TRUE)` can treat missing components as zero. A constructed total should be missing when any required component is missing, unless the decisions log justifies otherwise.
- Check whether survey weights and clustered standard errors are appropriate.

**Tables**

- Keep table-export commands in the same file as the analysis. Prefer explicit commands over unnecessary macros, functions or loops.
- Every number in the write-up should be traceable to stored results.
- After every export, check that the expected file was created or updated and that its contents match the statistical output.
- Only share approved research outputs.

---

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).