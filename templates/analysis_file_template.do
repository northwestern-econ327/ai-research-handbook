/* =============================================================================
    a01_summary_stats.do — [the table this file makes, one line]

    Inputs:    $clean/[COUNTRY]_household.dta
    Outputs:   $output/table1_[COUNTRY]_summary.tex
    Requires:  00_config.do (and config_local.do on your machine)

    Run from the project root.
    Self-contained: this file produces its own results and never
    depends on another analysis file having run first.
============================================================================= */

include "00_config.do"

local country "COUNTRY"

confirm file "$clean/`country'_household.dta"
use "$clean/`country'_household.dta", clear

local N_initial = _N

* ==========================================================================
* SAMPLE
* ==========================================================================

* [Restrictions for THIS table only — cleaning-level decisions belong
*  in the cleaning file. Document the reason and change in N.]

display "Initial N:  " `N_initial'
display "Analysis N: " _N

* ==========================================================================
* ANALYSIS
* ==========================================================================

* [Your code here. Consider survey weights and standard errors.]

* ==========================================================================
* EXPORT
* ==========================================================================

* Example using the estout package (install if needed and approved):
*
* estpost summarize [varlist]
* esttab using "$output/table1_`country'_summary.tex", replace ///
*     cells("mean(fmt(2)) sd(fmt(2)) count(fmt(0))") ///
*     label booktabs nonumber title("Summary statistics")
*
* confirm file "$output/table1_`country'_summary.tex"

* Check that exported results match the current analysis.
* Only share approved research outputs.

* Adapted from Emily Beam's AI-assisted research programming materials.
* https://github.com/eabeam/umd-dev-econ-ai/ — CC BY 4.0