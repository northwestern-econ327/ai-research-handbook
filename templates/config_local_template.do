/* =============================================================================
    config_local_template.do — your machine's file paths

    Economics 327: Economic Development in Africa
    Northwestern University

    Copy this file to config_local.do and complete the paths below.

    config_local.do stays on your machine and out of GitHub.
    Different research partners will have different paths.
============================================================================= */

* --- Location of your weekly GitHub project repository ---

global root ""

* Mac example:
* global root "/Users/you/Documents/Econ327/paper01"

* Windows example:
* global root "C:/Users/you/Documents/Econ327/paper01"


* --- Location of your original survey data ---
* Store these outside your GitHub repository.
* Original survey data should never be modified.

global raw ""

* Example:
* global raw "/Users/you/Documents/Econ327_Data/raw"


* --- Location of your cleaned and intermediate data ---
* Store these outside your GitHub repository.
* Use a separate folder for each weekly project.

global clean ""

* Example:
* global clean "/Users/you/Documents/Econ327_Data/clean/paper01"


* --- Notes ---
*
* Create the required directories before running your analysis.
*
* If you are working with multiple countries, organise your
* data into country-specific subdirectories where appropriate.
*
* Always use storage locations authorised under the course's
* data-use instructions.
*
* Never commit this completed configuration file to GitHub.

/* =============================================================================
    Adapted from Emily Beam's AI-assisted research programming materials.
    https://github.com/eabeam/umd-dev-econ-ai/
    CC BY 4.0
============================================================================= */