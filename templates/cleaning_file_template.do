/* =============================================================================
    01_clean_household.do — [what this file builds, one line]

    Inputs:    $raw/[COUNTRY]/[MODULE].dta
    Outputs:   $clean/[COUNTRY]_household.dta
    Requires:  00_config.do (and config_local.do on your machine)

    Run from the project root.
    Log every substantive drop / recode / imputation / restriction
    in RESEARCH_DECISIONS.md.
============================================================================= */

include "00_config.do"

* --- Project settings (replace these) ---
local country "COUNTRY"
local module  "MODULE"
local id      "hhid"

* --- Validate inputs ---
confirm file "$raw/`country'/`module'.dta"

* --- Load raw data (never save back to $raw) ---
use "$raw/`country'/`module'.dta", clear

local N_initial = _N

* ==========================================================================
* CLEAN
* ==========================================================================

* [Your code here. Comments say WHY: cite the questionnaire,
*  codebook or research decisions log.]

* --- Track your sample as you go ---
* count                        // note N after each restriction

* ==========================================================================
* VALIDATE + SAVE
* ==========================================================================

isid `id'                       // check that the identifier is unique

display "Initial N: " `N_initial'
display "Final N:   " _N

if _N == 0 {
    display as error "The cleaned dataset is empty."
    exit 2000
}

compress
save "$clean/`country'_household.dta", replace

* Adapted from Emily Beam's AI-assisted research programming materials.
* https://github.com/eabeam/umd-dev-econ-ai/ — CC BY 4.0