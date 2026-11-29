# Research Decisions Log — Template

*Cleaning, variable construction and empirical choices are research decisions. This log makes them visible — including the ones an AI agent made on your behalf. Audit the agent's code and log each consequential decision as if you had made it yourself. (You did.)*

## Project Information

- **Assignment**:
- **Research partners**:
- **Research question**:
- **Date**:

## Dataset Information

| Country | Dataset and Year | Unit of Observation | Original Sample Size | Analyst |
|---|---|---|---:|---|
| | | | | |
| | | | | |
| | | | | |

---

## Instructions

For each important research decision, document your reasoning below. There are no universally "correct" answers to cleaning decisions — but every decision must be justified and its consequences understood.

Before filling this out, explore the data using `summarize`, `tabulate`, `codebook` (Stata), or `summary()`, `table()`, `str()` (R).

Ask AI to help flag potential issues, but make all final decisions yourselves.

## Research Decisions

| Issue # | Country / Dataset | What We Found | Decision | Justification | Alternative Considered | Impact on Sample or Results |
|:---:|---|---|---|---|---|---|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |
| 5 | | | | | | |

Add rows as necessary.

---

## Column Guide

- **Country / Dataset**: Which dataset is affected, or whether the decision applies to all countries.
- **What We Found**: Describe the issue precisely (e.g., "12 respondents have missing earnings").
- **Decision**: What you did (e.g., "Recoded to missing", "Dropped observations", "Kept as-is").
- **Justification**: Why this is the right call for your analysis.
- **Alternative Considered**: What else you could have done and why you didn't.
- **Impact on Sample or Results**: How many observations are affected, or how the decision changes your estimates or interpretation.

## Comparing Countries

When comparing results across countries, check that variable definitions, units, reference periods and sample restrictions are comparable.

Record any important harmonisation decisions in the table above and explain any remaining limitations.

---

## Final Sample Summary

| Country / Dataset | Analysis | Original N | Final N | Explanation of Changes |
|---|---|---:|---:|---|
| | | | | |
| | | | | |
| | | | | |

All research partners should review and understand the decisions before submitting the assignment.

---

> **Every cleaning decision is a research decision. If you can't justify it, don't do it.**

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).