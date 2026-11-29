# =============================================================================
# 01_clean_household.R — [what this file builds, one line]
#
# Inputs:    raw/[COUNTRY]/[MODULE].dta
# Outputs:   clean/[COUNTRY]_household.dta
# Requires:  00_config.R (and config_local.R on your machine)
#
# Run from the project root.
# Log every substantive drop / recode / imputation / restriction
# in RESEARCH_DECISIONS.md.
# =============================================================================

source("00_config.R")

library(haven)

# --- Project settings (replace these) ---
country <- "COUNTRY"
module  <- "MODULE"
id      <- "hhid"

# --- Validate inputs ---
input_file <- file.path(raw, country, paste0(module, ".dta"))
stopifnot(file.exists(input_file))

# --- Load raw data (never save back to raw) ---
household <- read_dta(input_file)

N_initial <- nrow(household)

# ==========================================================================
# CLEAN
# ==========================================================================

# [Your code here. Comments say WHY: cite the questionnaire,
#  codebook or research decisions log.]

# --- Track your sample as you go ---
# nrow(household)                # note N after each restriction

# ==========================================================================
# VALIDATE + SAVE
# ==========================================================================

# Check that identifiers exist, are non-missing and are unique.
stopifnot(all(id %in% names(household)))
stopifnot(!anyNA(household[id]))
stopifnot(anyDuplicated(household[id]) == 0)
stopifnot(nrow(household) > 0)

cat("Initial N:", N_initial, "\n")
cat("Final N:", nrow(household), "\n")

write_dta(household, file.path(clean, paste0(country, "_household.dta")))

# Adapted from Emily Beam's AI-assisted research programming materials.
# https://github.com/eabeam/umd-dev-econ-ai/ — CC BY 4.0