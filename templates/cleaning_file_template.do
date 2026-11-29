/* =============================================================================
    01_clean_[country]_household.do — [what this file builds, one line]

    Economics 327: Economic Development in Africa
    Northwestern University

    Inputs:    $raw/[COUNTRY]/[MODULE].dta
    Outputs:   $clean/[COUNTRY]_household.dta
    Requires:  00_config.do (and config_local.do on your machine)

    Run this file from the root directory of your project repository.

    Decisions: every substantive drop / recode / imputation / restriction
    made here should be documented in RESEARCH_DECISIONS.md.
============================================================================= */

version 17

include "00_config.do"

* ==========================================================================
* PROJECT-SPECIFIC SETTINGS
* ==========================================================================

* Replace these with the appropriate country, dataset and identifier.

local country "COUNTRY"
local module  "MODULE"
local id      "hhid"

* ==========================================================================
* VALIDATE INPUTS AND LOAD RAW DATA
* ==========================================================================

* Check that the required input file exists.

confirm file "$raw/`country'/`module'.dta"

* Load original survey data.
* Never modify or save over the original data.

use "$raw/`country'/`module'.dta", clear

* Record the initial sample size.

count
local N_initial = r(N)

* Inspect the structure of the dataset.

describe

* ==========================================================================
* CLEAN
* ==========================================================================

* [Your cleaning code goes here.]
*
* Comments should explain WHY you are making a particular choice.
* Where appropriate, cite the survey questionnaire, codebook,
* research plan or research decisions log.
*
* Before recoding a variable, check its original definition,
* units, value labels and missing-value codes.
*
* Do not confuse missing values with genuine zeros.


* --- Example: inspect a variable ---
*
* summarize age, detail
* tabulate age, missing


* --- Example: restrict the sample ---
*
* Only implement restrictions justified by your research question.
*
* count
* keep if age >= 18 & age < .
* count
*
* Record the reason for the restriction and its effect on N.


* --- Example: merge another survey module ---
*
* Check the identifiers and expected merge relationship first.
*
* merge 1:1 `id' using "$raw/`country'/other_module.dta"
* tabulate _merge
*
* Investigate unmatched observations before dropping _merge.
* Assert the expected merge outcome before continuing.


* ==========================================================================
* VALIDATE
* ==========================================================================

* Check that the identifier uniquely identifies observations.
* Replace hhid with the appropriate identifier or combination of identifiers.

isid `id'

* Record the final sample size.

count
local N_final = r(N)

display "Initial sample size: `N_initial'"
display "Final sample size:   `N_final'"
display "Change in N:         " `N_final' - `N_initial'

* Check that the dataset is not empty.

assert _N > 0

* [Add further checks appropriate to your research question.]


* ==========================================================================
* SAVE CLEANED DATA
* ==========================================================================

* Save cleaned data outside the GitHub repository.
* Never save over the original survey data.

compress

save "$clean/`country'_household.dta", replace

confirm file "$clean/`country'_household.dta"

/* =============================================================================
    Adapted from Emily Beam's AI-assisted research programming materials.
    https://github.com/eabeam/umd-dev-econ-ai/
    CC BY 4.0
============================================================================= */