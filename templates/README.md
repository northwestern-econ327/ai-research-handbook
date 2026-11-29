# Templates

These files provide starting points for your weekly research projects in Economics 327. They are designed to help you organise your code, collaborate with your research partners and produce reproducible empirical results.

You will become increasingly familiar with these templates throughout the quarter. Adapt them to your research questions, countries and datasets rather than starting from scratch each week.

## Weekly project repository

The [weekly project template](https://github.com/northwestern-econ327/weekly-project-template) brings these files together into a single research repository.

Each week, your group will work in a shared, private GitHub repository based on this template. You will receive instructions for accessing your repository through Canvas.

You do not need to download every file on this page individually if you are working from the weekly project template.

For guidance on organising your research and working with your partners, see [Weekly research projects](../assignment/README.md).

## Shared research templates

These files apply to all research projects, regardless of whether you use Stata or R.

| File | What it is |
|---|---|
| [`AGENTS.md`](AGENTS.md) | House rules for AI coding assistants. These instructions help keep code readable, research decisions transparent and results reproducible. Adapt the project-specific details, but retain the core research standards. |
| [`CLAUDE.md`](CLAUDE.md) | Allows Claude Code to access the same research instructions contained in `AGENTS.md`. |
| [Research decisions log](../materials/cleaning_decision_log.md) | A template for documenting important decisions about data cleaning, variable construction, sample selection and empirical methods. |
| [`.gitignore` template](../materials/econ_gitignore_template) | Helps prevent survey data, personal configuration files and temporary files from being accidentally committed to GitHub. |

Codex reads `AGENTS.md` directly. Claude Code uses `CLAUDE.md`, which references `AGENTS.md`. Keep both files in the root directory of your project repository.

## Stata templates

Use these files if you are conducting your analysis in Stata.

| File | What it is |
|---|---|
| [`00_config.do`](00_config.do) | The shared configuration file that other do-files include. Defines the project's directory structure and loads your local configuration. |
| [`config_local_template.do`](config_local_template.do) | Copy to `config_local.do` and specify the locations of your project and datasets on your computer. Your completed local configuration file should not be committed to GitHub. |
| [`cleaning_file_template.do`](cleaning_file_template.do) | A starting point for preparing survey data: load, clean, validate and save. |
| [`analysis_file_template.do`](analysis_file_template.do) | A starting point for a self-contained analysis file that produces a table, figure or set of statistical results. |

## R templates

Use these files if you are conducting your analysis in R.

| File | What it is |
|---|---|
| [`00_config.R`](00_config.R) | The shared configuration file that other R scripts source. Defines the project's directory structure and loads your local configuration. |
| [`config_local_template.R`](config_local_template.R) | Copy to `config_local.R` and specify the locations of your project and datasets on your computer. Your completed local configuration file should not be committed to GitHub. |
| [`cleaning_file_template.R`](cleaning_file_template.R) | A starting point for importing, cleaning, validating and saving survey data. |
| [`analysis_file_template.R`](analysis_file_template.R) | A starting point for a self-contained analysis script that produces a table, figure or set of statistical results. |

You do not need to learn both Stata and R. Choose the language you are most comfortable working with.

Group members may use different programming languages, provided their research methods, variable definitions and results are consistent and appropriately documented.

## A note on configuration files

Different members of your research group will store their datasets and project files in different locations on their computers.

Hardcoding personal file paths into shared code makes it difficult for your research partners to run that code.

The two-file configuration pattern solves this problem:

- `00_config.do` or `00_config.R` contains shared project settings and is committed to GitHub.
- `config_local.do` or `config_local.R` contains your personal file paths and is excluded from GitHub.

Each group member creates their own local configuration file using the appropriate template.

This allows everyone to work with the same shared code without needing to change file paths whenever someone else runs it.

## Working with different countries

When your research partners specialise in different countries, you will often need separate cleaning and analysis scripts for each dataset.

Use clear filenames that identify the country and purpose of each script. For example:

- `01_clean_ghana.do`
- `01_clean_nigeria.R`
- `02_analyse_ghana.do`
- `02_analyse_nigeria.R`

Agree on comparable variable definitions, measurement units, sample restrictions and empirical methods before beginning your analysis.

Document important differences between countries in your research decisions log.

## A note on data storage

Never commit survey microdata to GitHub, even when your repository is private.

Store raw and intermediate survey data in authorised locations outside your GitHub repository. Use your local configuration file to tell your code where these datasets are stored.

The `.gitignore` template provides an additional safeguard against accidental uploads, but it does not replace careful data management or prevent AI coding assistants from accessing local files.

Follow the course's data-use instructions and Northwestern University's guidance on responsible AI use.

## Attribution

These templates are adapted from [AI-assisted research programming](https://github.com/eabeam/umd-dev-econ-ai/), developed by Emily Beam (University of Vermont) for graduate development economics at the University of Maryland.

The original materials draw on [Thinking with Agents](https://eabeam.github.io/teaching-ai/) and are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Adaptations for Economics 327 at Northwestern University include R programming templates, collaborative research workflows, cross-country comparisons, and compatibility with both Codex and Claude Code.