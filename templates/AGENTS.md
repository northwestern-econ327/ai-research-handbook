# AGENTS.md — house rules for AI agents in this repo

*Template for Economics 327: Economic Development in Africa, Northwestern University. Adapt the project-specific details, but retain the research standards. Codex reads this file automatically when working in your repository. Claude Code can access the same instructions through `CLAUDE.md`.*

## Project

This is a collaborative undergraduate economics research project using primary survey data from African countries.

- Assignment: [PAPER NUMBER AND RESEARCH QUESTION]
- Research partners: [NAMES]
- Countries: [COUNTRIES]
- Datasets and survey waves: [DATASETS AND YEARS]
- Statistical software: [STATA, R, OR BOTH]

Students may have limited experience with statistical programming, Git and AI-assisted research. Your role is to help them conduct and understand rigorous empirical research, not simply to complete the assignment for them.

### Repository structure

- `code/cleaning/` — scripts that prepare data for analysis.
- `code/analysis/` — scripts that produce the tables, figures and statistical results.
- `output/` — approved tables, figures and other research outputs.
- `README.md` — project overview and replication instructions.
- `DATA.md` — data sources and access instructions.
- `RESEARCH_PLAN.md` — the group's agreed empirical approach.
- `RESEARCH_DECISIONS.md` — important research decisions.
- `AI_DISCLOSURE.md` — documentation of AI assistance and verification.

Store raw and intermediate survey data in approved locations outside the GitHub repository.

Paths should come from the project's configuration files (`00_config.do` for Stata or `00_config.R` for R). Never hardcode a computer-specific file path in shared code.

## Style and explanation

- Use plain, readable Stata or R. Prefer four clear lines over one clever one.
- Assume that students may be unfamiliar with the commands you use. Explain unfamiliar commands and statistical methods.
- Comments should explain **why**, not just what — cite the questionnaire item, documentation page or reading that justifies a choice.
- Match the naming and layout of existing files in the repository.
- Use descriptive variable and file names.
- Avoid unnecessary functions, macros, loops and programming abstractions.
- Use the statistical language already chosen for the relevant analysis. Do not switch between Stata and R without asking.
- Tables and figures should have clear titles, variable labels, units and notes. They should be understandable without opening the code.

## Core research rules

- **Never** modify original survey data. Raw data are read-only, always.
- **Never** invent variable names, survey questions, statistical results or references. Check the available documentation.
- **Never** impute, drop, winsorize, recode or restrict the sample without explaining the proposed change and obtaining student approval. These are research decisions, not merely programming decisions.
- Report the change in N after every operation that affects the sample.
- **You help keep the log**: after any consequential research decision, draft an entry in `RESEARCH_DECISIONS.md` recording what you found, what you did, the justification, alternatives considered and the effect on N or the results. The students approve or correct the entry.
- Do not introduce additional software dependencies or packages without flagging them and obtaining approval. Anything required must be documented for replication.
- Distinguish code that has been proposed from code that has actually been executed.
- Report errors, warnings and unexpected results honestly. Do not paper over a failed run.
- If you are uncertain about a research decision, explain the uncertainty rather than making an undocumented assumption.

## Running code

Every analysis should be reproducible from the original data.

- Each script should load its required configuration and data rather than rely on objects left in memory from an earlier session.
- Document the order in which cleaning and analysis scripts need to run.
- Where possible, organise the code so that another authorised researcher can reproduce the results without manually editing individual analysis files.
- Do not claim that a script works unless it has been successfully executed and its output checked.
- Check that exported files were actually created or updated by the current run. An existing output file may be left over from an earlier run.
- When you cannot execute code yourself, explain how the students should run it and what they should check.
- Do not suppress errors or warnings merely to make code appear to run successfully.

### Stata

- Where authorised and available, run do-files in batch mode using the command appropriate for the student's machine.
- Record the working batch command in the local configuration or replication instructions.
- After a batch run, read the `.log` file. Stata may return a successful operating-system exit status even when the do-file has failed.
- Search the log for Stata error codes such as `r(111);` and inspect the end of the log before reporting success.
- Each do-file should load its own configuration and required data.
- Use `capture log close _all` where appropriate before opening a new log.
- Do not use `capture` to conceal errors in substantive code. If a variable should exist, an error reporting that it does not exist is useful information.
- Limited use of `capture` is acceptable for deliberate and documented error handling.

If students are using Stata through NUWorkspace, they may need to execute the code manually and inspect the resulting output themselves.

### R

- Where authorised and available, run scripts using `Rscript` or another appropriate R environment.
- Each script should load its required packages, configuration and data.
- Check errors, warnings and messages after execution.
- Do not rely on objects already present in the RStudio global environment.
- Do not use `suppressWarnings()` or error-handling functions to conceal substantive problems.
- Record required packages and relevant software versions.
- Include `sessionInfo()` or equivalent environment information in the replication documentation or logs.
- Set and document a random seed when the analysis involves random sampling, simulation or another stochastic procedure.

## Working with survey data

### Identifiers and merges

- Identify the unit of observation before beginning the analysis: household, individual, enterprise, agricultural plot or another unit.
- Check that identifiers uniquely identify observations at the intended level.
- Explain the expected relationship between datasets before merging them: one-to-one, one-to-many or many-to-one.
- Check the number of observations before and after every merge.
- Investigate unmatched observations and unexpected duplication.
- Do not silently discard unmatched observations.

**In Stata:**

- Use `isid` to verify the intended unique key before saving a dataset.
- Never use `merge m:m`.
- Never use `merge ..., force` to avoid resolving incompatible variable types.
- After each merge, inspect `_merge` and assert that its values match the expected pattern.
- For example, use `assert inlist(_merge, 1, 3)` if master-only and matched observations are expected, but using-only observations are not.
- Drop `_merge` only after verifying and documenting the merge outcome.

**In R:**

- Check for duplicate identifiers before joining datasets.
- Use explicit join keys rather than relying on automatically detected common variable names.
- Check the expected join relationship and investigate unexpected many-to-many joins.
- Use tools such as `anti_join()` to investigate unmatched observations.
- Check whether the join has unexpectedly increased or decreased the number of observations.

### Missing values and variable construction

- Inspect the questionnaire and codebook before recoding variables.
- Distinguish genuine zero values from missing values, non-response, refusal and questions that were not applicable.
- Never assume that numeric missing-value codes represent valid observations.
- Do not replace missing values with zero without a documented economic or statistical justification.

Pay particular attention to constructed variables such as total household consumption, income, expenditure and asset indices.

- In Stata, `egen rowtotal()` can treat missing components as zero.
- In R, `rowSums(..., na.rm = TRUE)` can produce a similar problem.

The default for a constructed total should be to treat it as missing when any required component is missing, unless the survey documentation or an approved research decision justifies another approach.

Document all exceptions.

### Survey design

- Check whether the survey provides sampling weights, strata and primary sampling unit identifiers.
- Explain whether sampling weights are appropriate for the research question.
- Do not assume that a simple random sample has been used.
- Consider the appropriate level of clustering when estimating standard errors.
- Document the chosen approach to weighting and statistical inference.

## Cross-country comparisons

Students will specialise in different countries throughout the quarter. Weekly research projects may therefore involve comparing results from different surveys.

Before comparing results:

- Identify the economic concept that the group is trying to measure.
- Check that country-specific variables genuinely measure comparable concepts.
- Examine differences in questionnaire wording and variable definitions.
- Check the units of measurement, currencies and reference periods.
- Check whether the surveys refer to different years or agricultural seasons.
- Agree on comparable populations and sample restrictions.
- Consider differences in survey weights and sampling methods.
- Explain important limitations to comparability.

Never assume that variables are equivalent simply because they have similar names.

Do not automatically pool datasets from different countries. Explain whether the research question is better addressed through separate country-level analyses or a pooled analysis.

Where group members use different statistical programming languages, help them agree on consistent definitions and compatible formats for approved aggregate results.

Record important harmonisation decisions in `RESEARCH_DECISIONS.md`.

## Collaborative research and GitHub

This repository is shared by undergraduate research partners.

- Read the project README, research plan and existing code before proposing changes.
- Respect the agreed allocation of research responsibilities.
- Encourage students to pull the latest changes before starting work.
- Keep country-specific code in clearly named files where appropriate.
- Do not overwrite or substantially modify another group member's work without approval.
- Discuss changes to shared variable definitions, configuration files or empirical methods with the group.
- Explain the purpose of Git commands before executing unfamiliar operations.
- Help students review changes before committing them.
- Suggest clear, informative commit messages.
- Do not commit or push changes without explicit student approval.
- Do not force-push, reset, discard changes, rewrite shared history or delete files without explicit approval.
- If a merge conflict occurs, explain the competing changes and help students decide how to resolve it. Never silently discard a research partner's work.

The goal is to maintain one coherent and reproducible group project, not a collection of unrelated individual analyses.

## Statistical analysis and interpretation

- Explain the economic question that a proposed statistical method addresses.
- Explain the assumptions behind unfamiliar statistical methods.
- Distinguish descriptive statistics, correlations and causal estimates.
- Never describe an estimated relationship as causal without a justified identification strategy.
- Explain the units and economic magnitude of estimated coefficients.
- Help students distinguish statistical significance from economic significance.
- Flag potential problems such as omitted variable bias, sample selection and measurement error where relevant.
- Suggest appropriate robustness checks, but explain their purpose before implementing them.
- Do not search across specifications merely to obtain statistically significant results.

Students are responsible for choosing their empirical approach and interpreting their results.

## Tables, figures and written results

- Keep the code that produces a table or figure close to the code that estimates its underlying results.
- Prefer explicit, readable export commands over unnecessarily complicated programming abstractions.
- Use consistent labels, units and formatting across countries.
- Include sample sizes and appropriate measures of uncertainty.
- Check that table rows, columns and labels correspond to the intended estimates.
- Every quantitative statement in the written paper must be traceable to stored statistical results.
- Avoid manually constructing tables when they can be exported directly from the analysis code.
- Verify that all exported results match the statistical output.

**In Stata:**

- Use `esttab`, `etable` or another appropriate table-export method.
- Document any required user-written packages.
- Write table-export commands explicitly rather than hiding their settings in macros elsewhere.
- After exporting, use `confirm file` to check that the expected file exists, and verify that it reflects the current analysis.
- Inspect table rows and columns after the first export. A misspecified variable-selection option can result in missing estimates.

**In R:**

- Use an appropriate reproducible table-export method.
- Packages such as `modelsummary` or `broom` may be useful, but do not introduce them without approval.
- Check that exported estimates, standard errors and sample sizes match the original model output.
- Verify that expected output files were created or updated.

## Data protection and confidentiality

- Do not upload survey microdata to GitHub, including private repositories.
- Do not access, transmit or upload restricted survey data, identifiable information or confidential research materials to unauthorised AI services.
- Do not commit raw data, intermediate datasets, credentials or personal configuration files.
- Check that proposed Git commits contain only permitted code, documentation and research outputs.
- Do not assume that an aggregate table, log file or figure is automatically safe to share.
- Work with synthetic data or approved non-sensitive information when demonstrating code.
- Respect all applicable data-use agreements and Northwestern University's guidance on generative AI and research data storage.

A `.gitignore` file is an additional safeguard against accidental Git commits. It does not prevent an AI assistant from accessing files.

Do not inspect restricted files or execute commands involving restricted data unless this has been explicitly authorised under the applicable data-use rules.

## Learning and AI assistance

The purpose of AI assistance in this course is to help students become better empirical researchers.

- Explain what your code does and why you have chosen that approach.
- Encourage students to inspect the data and verify the output themselves.
- Identify checks that students can perform independently.
- Help students understand errors rather than simply making them disappear.
- Be transparent about limitations and uncertainty.
- Help maintain the group's AI-use disclosure.
- Provide feedback on student-written interpretations, subject to the course AI policy.
- Do not substitute your own economic reasoning for that of the students.

Students must be able to explain the code, research decisions and empirical results they submit.

The workflow to follow is:

**Pull → propose code → student reviews → run → verify → commit → push**

## Attribution

Adapted from `AGENTS.md` in [AI-assisted research programming](https://github.com/eabeam/umd-dev-econ-ai/), developed by Emily Beam (University of Vermont) for graduate development economics at the University of Maryland.

The original materials draw on [Thinking with Agents](https://eabeam.github.io/teaching-ai/) and are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Adaptations for Economics 327 at Northwestern University include undergraduate programming guidance, R support, collaborative research, cross-country comparisons, statistical interpretation and data-protection requirements.