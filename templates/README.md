# Templates

Working versions of everything the lecture refers to. These aren't rules — they're starting points. Adapt them to your weekly research projects, and by March they'll be *yours*.

The [weekly project template](https://github.com/northwestern-econ327/weekly-project-template) brings these files together in a shared repository for your research group.

## Stata templates

| File | What it is |
|---|---|
| [`00_config.do`](00_config.do) | The paths file every other do-file includes. |
| [`config_local_template.do`](config_local_template.do) | Copy to `config_local.do` (gitignored) and set your personal file paths. |
| [`cleaning_file_template.do`](cleaning_file_template.do) | Skeleton for a cleaning file: load raw data, clean, validate, save. |
| [`analysis_file_template.do`](analysis_file_template.do) | Skeleton for a self-contained analysis file: one file, one table or figure. |

## R templates

| File | What it is |
|---|---|
| [`00_config.R`](00_config.R) | The paths file every other R script sources. |
| [`config_local_template.R`](config_local_template.R) | Copy to `config_local.R` (gitignored) and set your personal file paths. |
| [`cleaning_file_template.R`](cleaning_file_template.R) | Skeleton for a cleaning script: load raw data, clean, validate, save. |
| [`analysis_file_template.R`](analysis_file_template.R) | Skeleton for a self-contained analysis script: one file, one table or figure. |

## Shared templates

| File | What it is |
|---|---|
| [`AGENTS.md`](AGENTS.md) | House rules for AI coding assistants — keeps agent code readable and research decisions visible. |
| [`CLAUDE.md`](CLAUDE.md) | Allows Claude Code to read the same instructions as Codex. Keep both files in the project root. |
| [Research decisions log](../materials/cleaning_decision_log.md) | Document important cleaning, measurement and empirical decisions. |
| [`.gitignore` template](../materials/econ_gitignore_template) | Helps prevent accidental uploads of survey data and personal files. |

A note on the config pattern: the shared `00_config.do` or `00_config.R` never contains personal file paths. Each research partner sets their own paths in their local configuration file, so the shared code can run on different machines.

Keep raw and cleaned survey data outside the GitHub repository. When comparing countries, use country-specific filenames to avoid overwriting your partners' work.

---

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).