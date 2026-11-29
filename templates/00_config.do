/* =============================================================================
    00_config.do — project paths and settings

    Economics 327: Economic Development in Africa
    Northwestern University

    Run scripts from the root directory of your project repository.

    Every cleaning and analysis file starts with: include "00_config.do"

    Your personal file paths live in config_local.do (gitignored):
    copy config_local_template.do -> config_local.do and set your paths there.
============================================================================= */

version 17

* --- Load personal file paths ---
include "config_local.do"

* --- Check that the local configuration has been completed ---
if "$root" == "" | "$raw" == "" | "$clean" == "" {
    display as error "Complete config_local.do before running this file."
    exit 198
}

* --- Shared project paths ---
global code     "$root/code"
global output   "$root/output"

* --- Flag so files can check the config ran ---
global config_loaded 1

/* =============================================================================
    Adapted from Emily Beam's AI-assisted research programming materials.
    https://github.com/eabeam/umd-dev-econ-ai/
    CC BY 4.0
============================================================================= */