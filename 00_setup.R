# ==============================================================================
# BUAD 405 Applied Econometrics — 00_setup.R
# Run ONCE inside RStudio after opening BUAD405.Rproj (click Source).
# Safe to re-run on uni lab PCs: skips packages that are already installed.
# ==============================================================================

# Lean core package list for the first half of the semester
# (Additional packages for PCA/SEM/Time Series/QTA are installed only when needed)
required_packages <- c(
  "dplyr",        # data wrangling (filter, mutate, select, arrange)
  "readr",        # clean CSV import without mangling column names
  "ggplot2",      # clear, publication-ready charts
  "lmtest",       # coeftest() for hypothesis tests with robust SEs
  "sandwich",     # vcovHC() heteroskedasticity-robust standard errors
  "car",          # VIF and regression diagnostics
  "broom",        # tidy() regression output into clean tables
  "modelsummary"  # side-by-side regression comparison tables
)

# Install only what is missing (fast on university lab PCs)
missing_packages <- required_packages[
  !(required_packages %in% installed.packages()[, "Package"])
]

if (length(missing_packages) > 0) {
  cat("Installing", length(missing_packages), "missing package(s):",
      paste(missing_packages, collapse = ", "), "\n")
  install.packages(missing_packages, dependencies = TRUE)
} else {
  cat("All core BUAD 405 packages are already installed!\n")
}

# Load packages quietly and verify project root
suppressPackageStartupMessages(
  invisible(lapply(required_packages, library, character.only = TRUE))
)

cat("\n--- BUAD 405 Lab Health Check ---\n")
cat("R version       :", R.version.string, "\n")
cat("Working folder  :", getwd(), "\n")
cat("Data file found :",
    file.exists("data/tutorial02_linear_regression/country_context_2020.csv"), "\n")
cat("Packages ready  :", length(required_packages), "of", length(required_packages), "\n")
cat("---------------------------------\n")
cat("You are ready to open your tutorial script!\n")
