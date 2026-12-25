# ==============================================================================
# BUAD 405 Applied Econometrics — 00_setup.R
# Run ONCE on Posit.Cloud after importing your fork (click "Source").
# Safe to re-run anytime: skips packages that are already installed.
# ==============================================================================

required_packages <- c(
  "dplyr",        # data wrangling (filter, mutate, select, arrange)
  "readr",        # clean CSV import
  "readxl",       # reading .xlsx codebooks
  "tidyr",        # reshaping tables
  "ggplot2",      # scatter plots and regression visuals
  "lmtest",       # coeftest() for hypothesis tests with robust SEs
  "sandwich",     # vcovHC() heteroskedasticity-robust standard errors
  "car",          # VIF and regression diagnostics
  "broom",        # tidy() model summaries
  "modelsummary", # clean side-by-side regression tables
  "knitr",        # knitting reports
  "rmarkdown"     # R Markdown support
)

missing_packages <- required_packages[
  !(required_packages %in% installed.packages()[, "Package"])
]

if (length(missing_packages) > 0) {
  cat("Installing", length(missing_packages), "missing package(s):",
      paste(missing_packages, collapse = ", "), "\n")
  install.packages(missing_packages)
} else {
  cat("All BUAD 405 packages are already installed!\n")
}

suppressPackageStartupMessages(
  invisible(lapply(required_packages, library, character.only = TRUE))
)

cat("\n--- BUAD 405 Posit.Cloud Health Check ---\n")
cat("R version       :", R.version.string, "\n")
cat("Project folder  :", getwd(), "\n")
cat("Folders ready   :", all(dir.exists(c("data", "scripts", "output", "submissions"))), "\n")
cat("Packages loaded :", length(required_packages), "/", length(required_packages), "\n")
cat("-----------------------------------------\n")
cat("You're all set! Open your weekly script inside scripts/.\n")
