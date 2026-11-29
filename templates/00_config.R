# =============================================================================
# 00_config.R — project paths and settings
#
# Economics 327: Economic Development in Africa
# Northwestern University
#
# Run scripts from the root directory of your project repository.
#
# Every cleaning and analysis script starts with: source("00_config.R")
#
# Your personal file paths live in config_local.R (gitignored):
# copy config_local_template.R to config_local.R and set your paths there.
# =============================================================================


# --- Load personal file paths ---

source("config_local.R")


# --- Check that the local configuration has been completed ---

if (any(c(root, raw, clean) == "")) {
  stop("Complete config_local.R before running this script.")
}


# --- Shared project paths ---

code   <- file.path(root, "code")
output <- file.path(root, "output")


# --- Flag so scripts can check the config ran ---

config_loaded <- TRUE


# =============================================================================
# Adapted from Emily Beam's AI-assisted research programming materials.
# https://github.com/eabeam/umd-dev-econ-ai/
# CC BY 4.0
# =============================================================================