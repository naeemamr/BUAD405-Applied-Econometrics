# ==============================================================================
# BUAD 405 Applied Econometrics — 00_setup.R
# Run ONCE inside RStudio after opening BUAD405.Rproj (click "Source").
# Safe to re-run anytime: skips packages that are already installed.
# ==============================================================================

required_packages <- c(
  "dplyr",        # clean data wrangling (filter, mutate, select, arrange)
  "readr",        # fast CSV import that keeps column names clean
  "ggplot2",      # crisp scatter plots and regression charts
  "lmtest",       # coeftest() for hypothesis tests with robust SEs
  "sandwich",     # vcovHC() for HC1 heteroskedasticity-robust SEs
  "car",          # VIF and regression diagnostics
  "broom",        # tidy() model output into clean tables
  "modelsummary"  # clean side-by-side regression comparison tables
)

missing_packages <- required_packages[
  !(required_packages %in% installed.packages()[, "Package"])
]

if (length(missing_packages) > 0) {
  cat("Installing", length(missing_packages), "missing package(s):",
      paste(missing_packages, collapse = ", "), "\n")
  install.packages(missing_packages, dependencies = TRUE)
} else {
  cat("All BUAD 405 core packages are already installed!\n")
}

suppressPackageStartupMessages(
  invisible(lapply(required_packages, library, character.only = TRUE))
)

cat("\n--- BUAD 405 Quick Health Check ---\n")
cat("R version       :", R.version.string, "\n")
cat("Project folder  :", getwd(), "\n")
cat("Demo CSV found  :", file.exists("demo/country_context_2020.csv"), "\n")
cat("Packages loaded :", length(required_packages), "/", length(required_packages), "\n")
cat("-----------------------------------\n")
cat("All set! Open demo/starter.R to begin.\n")
