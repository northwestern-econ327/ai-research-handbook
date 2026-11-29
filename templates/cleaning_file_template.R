# =============================================================================
# 01_clean_[country]_household.R — [what this file builds, one line]
#
# Economics 327: Economic Development in Africa
# Northwestern University
#
# Inputs:    raw/[COUNTRY]/[MODULE].dta
# Outputs:   clean/[COUNTRY]_household.dta
# Requires:  00_config.R (and config_local.R on your machine)
#
# Run this file from the root directory of your project repository.
#
# Decisions: every substantive drop / recode / imputation / restriction
# made here should be documented in RESEARCH_DECISIONS.md.
# =============================================================================

source("00_config.R")


# ==========================================================================
# REQUIRED PACKAGES
# ==========================================================================

library(haven)


# ==========================================================================
# PROJECT-SPECIFIC SETTINGS
# ==========================================================================

# Replace these with the appropriate country, dataset and identifier.

country <- "COUNTRY"
module  <- "MODULE"
id      <- "hhid"


# ==========================================================================
# VALIDATE INPUTS AND LOAD RAW DATA
# ==========================================================================

input_file <- file.path(
  raw,
  country,
  paste0(module, ".dta")
)

# Check that the required input file exists.

if (!file.exists(input_file)) {
  stop("Input file not found: ", input_file)
}

# Load original survey data.
# Never modify or save over the original data.

household <- read_dta(input_file)

# Record the initial sample size.

N_initial <- nrow(household)

# Inspect the structure of the dataset.

str(household)


# ==========================================================================
# CLEAN
# ==========================================================================

# [Your cleaning code goes here.]
#
# Comments should explain WHY you are making a particular choice.
# Where appropriate, cite the questionnaire, codebook,
# research plan or research decisions log.
#
# Before recoding a variable, check its original definition,
# units, value labels and missing-value codes.
#
# Do not confuse missing values with genuine zeros.


# --- Example: inspect a variable ---
#
# summary(household$age)
# table(household$age, useNA = "ifany")


# --- Example: restrict the sample ---
#
# Only implement restrictions justified by your research question.
#
# nrow(household)
#
# household <- subset(household, !is.na(age) & age >= 18)
#
# nrow(household)
#
# Record the reason for the restriction and its effect on N.


# --- Example: merge another survey module ---
#
# This example requires the dplyr package.
# Check identifiers and expected join relationships first.
#
# other_module <- read_dta(
#   file.path(raw, country, "other_module.dta")
# )
#
# dplyr::anti_join(household, other_module, by = id)
# dplyr::anti_join(other_module, household, by = id)
#
# household <- dplyr::left_join(
#   household,
#   other_module,
#   by = id,
#   relationship = "one-to-one",
#   na_matches = "never"
# )
#
# Check the sample size after merging.


# ==========================================================================
# VALIDATE
# ==========================================================================

# Check that the identifier exists.

if (!all(id %in% names(household))) {
  stop("Required identifier not found.")
}

# Check that identifiers are not missing.

if (anyNA(household[id])) {
  stop("Missing identifiers detected.")
}

# Check that identifiers uniquely identify observations.

if (anyDuplicated(household[id]) > 0) {
  stop("Duplicate identifiers detected.")
}

# Record the final sample size.

N_final <- nrow(household)

cat("Initial sample size:", N_initial, "\n")
cat("Final sample size:", N_final, "\n")
cat("Change in N:", N_final - N_initial, "\n")

# Check that the dataset is not empty.

stopifnot(N_final > 0)

# [Add further checks appropriate to your research question.]


# ==========================================================================
# SAVE CLEANED DATA
# ==========================================================================

# Save cleaned data outside the GitHub repository.
# Never save over the original survey data.

output_file <- file.path(
  clean,
  paste0(country, "_household.dta")
)

write_dta(household, output_file)

stopifnot(file.exists(output_file))


# ==========================================================================
# REPLICATION INFORMATION
# ==========================================================================

sessionInfo()


# =============================================================================
# Adapted from Emily Beam's AI-assisted research programming materials.
# https://github.com/eabeam/umd-dev-econ-ai/
# CC BY 4.0
# =============================================================================