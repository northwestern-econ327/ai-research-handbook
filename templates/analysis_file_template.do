/* =============================================================================
    a01_[country]_summary_stats.do — [the table or figure this file produces]

    Economics 327: Economic Development in Africa
    Northwestern University

    Inputs:    $clean/[COUNTRY]_household.dta
    Outputs:   $output/table1_[COUNTRY]_summary.tex
    Requires:  00_config.do (and config_local.do on your machine)

    Run this file from the root directory of your project repository.

    Self-contained: running this file produces its own results.
    It may read cleaning output, but it should never depend on another
    analysis file having run first.
============================================================================= */

version 17

include "00_config.do"

* ==========================================================================
* PROJECT-SPECIFIC SETTINGS
* ==========================================================================

* Replace with the appropriate country.

local country "COUNTRY"

* ==========================================================================
* VALIDATE INPUTS AND LOAD CLEANED DATA
* ==========================================================================

confirm file "$clean/`country'_household.dta"

use "$clean/`country'_household.dta", clear

count
local N_initial = r(N)

* ==========================================================================
* SAMPLE
* ==========================================================================

* [Restrictions specific to this analysis go here.]
*
* General data-cleaning decisions belong in the cleaning file.
* Analysis-specific restrictions should be justified and documented.

count
local N_analysis = r(N)

display "Initial sample size:  `N_initial'"
display "Analysis sample size: `N_analysis'"

assert _N > 0

* ==========================================================================
* ANALYSIS
* ==========================================================================

* [Your empirical analysis goes here.]
*
* Clearly explain which economic question the analysis addresses,
* how the variables are defined, and why the chosen statistical
* method is appropriate.


* --- Example: descriptive statistics ---
*
* summarize age education income


* --- Example: comparison across groups ---
*
* tabstat income, by(gender) statistics(mean sd count)


* --- Example: regression analysis ---
*
* regress income education age, vce(robust)
*
* Consider whether sampling weights or clustered standard errors
* are more appropriate for your particular dataset and analysis.


* ==========================================================================
* EXPORT
* ==========================================================================

* Export tables and figures directly from your analysis whenever possible.
* Do not manually copy results into tables if they can be exported by code.
*
* Only export and share results permitted under the course's data-use rules.


* --- Example: summary statistics table using estout ---
*
* The estpost and esttab commands require the user-written estout package.
*
* If approved and not already installed:
* ssc install estout
*
* estpost summarize age education income
*
* esttab using "$output/table1_`country'_summary.tex", replace ///
*     cells("mean(fmt(2)) sd(fmt(2)) count(fmt(0))") ///
*     label booktabs nonumber title("Summary statistics: `country'")
*
* confirm file "$output/table1_`country'_summary.tex"


* --- Example: export a figure ---
*
* histogram income, title("Distribution of income")
*
* graph export "$output/figure1_`country'_income.png", replace
*
* confirm file "$output/figure1_`country'_income.png"


* ==========================================================================
* VERIFY RESULTS
* ==========================================================================

* Before finishing, check:
*
* 1. The code ran successfully.
* 2. The sample is the one intended.
* 3. The variables measure the intended economic concepts.
* 4. Tables and figures have the correct labels and units.
* 5. Exported results match the Stata output.
* 6. Exported files were created or updated by this run.
* 7. The interpretation distinguishes correlation from causation.
* 8. The outputs are permitted to be shared.


/* =============================================================================
    Adapted from Emily Beam's AI-assisted research programming materials.
    https://github.com/eabeam/umd-dev-econ-ai/
    CC BY 4.0
============================================================================= */