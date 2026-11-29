# =============================================================================
# a01_summary_stats.R — [the table this file makes, one line]
#
# Inputs:    clean/[COUNTRY]_household.dta
# Outputs:   output/table1_[COUNTRY]_summary.csv
# Requires:  00_config.R (and config_local.R on your machine)
#
# Run from the project root.
# Self-contained: this file produces its own results and never
# depends on another analysis file having run first.
# =============================================================================

source("00_config.R")

library(haven)

country <- "COUNTRY"

input_file <- file.path(clean, paste0(country, "_household.dta"))
stopifnot(file.exists(input_file))

household <- read_dta(input_file)

N_initial <- nrow(household)

# ==========================================================================
# SAMPLE
# ==========================================================================

# [Restrictions for THIS table only — cleaning-level decisions belong
#  in the cleaning file. Document the reason and change in N.]

cat("Initial N:", N_initial, "\n")
cat("Analysis N:", nrow(household), "\n")

# ==========================================================================
# ANALYSIS
# ==========================================================================

# [Your code here. Consider survey weights and standard errors.]

# ==========================================================================
# EXPORT
# ==========================================================================

# Example summary statistics table:
#
# variables <- c("age", "education", "income")
#
# table1 <- data.frame(
#   Variable = variables,
#   Mean = sapply(household[variables], mean, na.rm = TRUE),
#   SD = sapply(household[variables], sd, na.rm = TRUE),
#   N = sapply(household[variables], function(x) sum(!is.na(x)))
# )
#
# table_file <- file.path(output, paste0("table1_", country, "_summary.csv"))
# write.csv(table1, table_file, row.names = FALSE)
# stopifnot(file.exists(table_file))

# Check that exported results match the current analysis.
# Only share approved research outputs.

# Adapted from Emily Beam's AI-assisted research programming materials.
# https://github.com/eabeam/umd-dev-econ-ai/ — CC BY 4.0