# Research Decisions Log — Template

*Cleaning, variable construction and empirical choices are research decisions. This log makes them visible — including those suggested by an AI coding assistant. When an agent writes your code, audit it for imputations, dropped observations, recodes and changes to your empirical approach.*

*All members of the research group are responsible for understanding and approving these decisions.*

## Project Information

- **Assignment**:
- **Research question**:
- **Research partners**:
- **Date**:

## Dataset Information

Complete one row for each dataset used in your analysis.

| Country | Dataset | Survey Wave | Unit of Observation | Original Sample Size | Analyst |
|---|---|---|---|---:|---|
| | | | | | |
| | | | | | |
| | | | | | |

---

## Instructions

For each important research decision, document your reasoning below. There are not always universally correct answers to data-cleaning or empirical decisions, but every decision must be justified and its consequences understood.

Before making decisions, consult the survey questionnaire and documentation, and explore the data using appropriate statistical commands.

Useful commands include:

- **Stata:** `summarize`, `tabulate`, `codebook`, `describe`
- **R:** `summary()`, `table()`, `str()`, `names()`

Ask AI to help identify potential issues, suggest alternatives and draft entries in this log. However, the research group must review and approve all consequential decisions.

You do not need to document every programming step. Focus on decisions that affect the sample, measurement, estimation, comparability or interpretation of your results.

---

## 1. Research Decisions

| Issue # | Country / Dataset | What We Found | Decision | Justification | Alternative Considered | Impact on Sample or Results |
|:---:|---|---|---|---|---|---|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |
| 5 | | | | | | |

Add further rows as necessary.

### Decisions worth documenting

- Selecting particular datasets or survey waves.
- Constructing variables from survey responses.
- Handling missing values and implausible observations.
- Imputing, recoding, dropping or winsorizing observations.
- Restricting the sample to a particular population.
- Merging different survey modules.
- Choosing whether to use survey weights.
- Selecting regression specifications and control variables.
- Choosing appropriate standard errors.
- Accepting, modifying or rejecting consequential AI suggestions.

### Column Guide

- **Country / Dataset**: Identify which dataset is affected, or indicate that the decision applies to all countries.

- **What We Found**: Describe the issue precisely.

- **Decision**: Explain what the group decided to do.

- **Justification**: Explain why the decision is appropriate for the research question. Refer to the questionnaire, codebook, economic reasoning or relevant literature where appropriate.

- **Alternative Considered**: Identify another possible approach and explain why it was not selected.

- **Impact on Sample or Results**: Record the number of observations affected, changes in sample size, or implications for the estimates and their interpretation.

### Illustrative examples

The following examples are hypothetical and do not represent actual survey results.

| Country / Dataset | What We Found | Decision | Justification | Alternative Considered | Impact on Sample or Results |
|---|---|---|---|---|---|
| Ghana | Some respondents have missing earnings | Exclude missing earnings from the earnings analysis | Earnings cannot be observed for these respondents | Impute earnings, which would require additional assumptions | N decreases from 500 to 488 |
| Nigeria | Earnings are reported for different reference periods | Convert earnings to a common monthly measure | Makes earnings comparable across respondents | Restrict the sample to monthly earners | N unchanged; earnings units change |
| All countries | Education and earnings may be jointly determined by other characteristics | Interpret the schooling coefficient as an association rather than a causal effect | The research design does not establish causal identification | Use a credible identification strategy if available | Changes interpretation, not N |

---

## 2. Cross-Country Comparability

Complete this section when your project compares results from different countries.

Survey variables with similar names may measure different economic concepts. Before comparing results, check whether the underlying measures are genuinely comparable.

| Economic Concept | Country-Specific Definitions | Agreed Approach | Remaining Limitations |
|---|---|---|---|
| | | | |
| | | | |
| | | | |

Consider differences in:

- Survey years and reference periods.
- Questionnaire wording.
- Variable definitions.
- Currencies and prices.
- Units of measurement.
- Household, individual or plot-level observations.
- Population coverage and sample restrictions.
- Survey weights and sampling methods.

### Illustrative example

| Economic Concept | Country-Specific Definitions | Agreed Approach | Remaining Limitations |
|---|---|---|---|
| Agricultural productivity | One survey records plot area in acres, another in hectares | Convert both to hectares before calculating yields | Differences in crop measurement and survey seasons may remain |

If the available measures are not directly comparable, explain the limitation rather than forcing the data into a common definition.

If all group members are studying the same country, this section may be omitted unless the analysis compares different datasets or survey waves.

---

## 3. Final Sample Summary

Complete one row for each distinct analytical sample.

| Country / Dataset | Analysis | Unit of Observation | Initial N | Final N | Explanation of Changes |
|---|---|---|---:|---:|---|
| | | | | | |
| | | | | | |
| | | | | | |

The final sample sizes should match those reported in your tables, figures and statistical output.

Different analyses may use different samples. Explain important differences, including observations excluded automatically because of missing regression variables.

When merging or aggregating data changes the unit of observation, report the original and resulting units rather than interpreting the change in N as observations being dropped.

---

## 4. Review Before Submission

- [ ] All consequential research decisions are documented.
- [ ] All group members understand and approve these decisions.
- [ ] Sample sizes match the statistical output.
- [ ] Important differences between countries are documented.
- [ ] AI-suggested research decisions have been reviewed.
- [ ] The submitted code implements the documented decisions.
- [ ] Remaining limitations are acknowledged in the paper.

Record the group's broader use of AI tools and verification procedures separately in `AI_DISCLOSURE.md`.

---

> **Every cleaning decision is a research decision. If you can't justify it, don't do it.**

## Attribution

Adapted from the Research Decisions Log developed by Emily Beam
as part of [AI-assisted research programming](https://github.com/eabeam/umd-dev-econ-ai/).

The original materials draw on
[Thinking with Agents](https://eabeam.github.io/teaching-ai/)
and are licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Adaptations for Economics 327 at Northwestern University include
collaborative research, R programming, cross-country comparability,
empirical specification choices and dataset-specific sample reporting.