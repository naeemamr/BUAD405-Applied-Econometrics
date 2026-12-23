# ==============================================================================
# BUAD 405 Applied Econometrics — Tutorial 2: Linear Regression in R
# TA Reference Solution (All numeric outputs verified against country_context_2020.csv)
# ==============================================================================

library(dplyr)        # data wrangling with the native pipe |>
library(readr)        # clean CSV reading
library(ggplot2)      # scatter plots and regression lines
library(lmtest)       # coeftest() for robust inference
library(sandwich)     # vcovHC() heteroskedasticity-robust standard errors
library(broom)        # tidy() model summaries
library(modelsummary) # clean side-by-side model comparison tables

# ---- Part 0: Load data & inspect 6-country toy slice -------------------------
dat <- read_csv(
  "data/tutorial02_linear_regression/country_context_2020.csv",
  show_col_types = FALSE
) |>
  mutate(
    log_gdp_pc_ppp = log(gdp_per_capita_ppp) # natural log of GDP per capita (PPP)
  )

toy <- dat |>
  filter(iso3c %in% c("EGY", "DEU", "GHA", "ZAF", "BRA", "USA")) |>
  select(country, iso3c, gdp_per_capita_ppp, log_gdp_pc_ppp, youth_unemployment)

print(toy)
# Expected toy highlights:
#   DEU: GDP = $60,300, Youth Unemp =  7.86%
#   EGY: GDP = $15,309, Youth Unemp = 18.46%
#   ZAF: GDP = $13,251, Youth Unemp = 59.61% (major outlier!)
#   GHA: GDP =  $6,413, Youth Unemp =  6.32%

# ---- Part A: Verify full dataset ---------------------------------------------
nrow(dat)                 # Expected: 16
sum(duplicated(dat$iso3c))# Expected: 0
colSums(is.na(dat))       # Expected: 0 NAs across all model columns

# ---- Part B: Visualize -------------------------------------------------------
p1 <- ggplot(dat, aes(x = log_gdp_pc_ppp, y = youth_unemployment, label = iso3c)) +
  geom_point(size = 3, color = "#1f6f5b") +
  geom_smooth(method = "lm", se = TRUE,
              color = "#c8553d", fill = "#c8553d", alpha = 0.15) +
  geom_text(vjust = -0.8, size = 3.2) +
  labs(
    title = "Youth Unemployment vs. Log GDP per Capita (16 Countries, 2020)",
    subtitle = "Cross-sectional association — not a causal relationship",
    x = "Log GDP per capita, PPP (natural log)",
    y = "Youth unemployment rate (%)"
  ) +
  theme_minimal(base_size = 12)

print(p1)

# ---- Part C: Model 1 (Simple OLS) --------------------------------------------
m1 <- lm(youth_unemployment ~ log_gdp_pc_ppp, data = dat)
summary(m1)
confint(m1)
# Verified Expected Output (N = 16):
#   (Intercept)    = 62.8765 (OLS SE = 44.9928, HC1 SE = 36.9596)
#   log_gdp_pc_ppp = -4.3139 (OLS SE =  4.5490, t = -0.95 | HC1 SE = 3.4765, t = -1.24)
#   R-squared      = 0.0604  (Adj R2 = -0.0068, RMSE = 14.6107)
#   10% GDP increase => -4.3139 * log(1.10) = -0.41 percentage points (imprecise; CI crosses 0)

# ---- Part D: Model 2 (Multiple OLS with Controls) ----------------------------
m2 <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + education_enrolment + internet_use,
  data = dat
)
summary(m2)
confint(m2)
# Verified Expected Output (N = 16):
#   (Intercept)         =  94.1409 (OLS SE = 48.5844 | HC1 SE = 43.3834)
#   log_gdp_pc_ppp      = -12.6983 (OLS SE =  6.6080, t = -1.92 | HC1 SE = 5.8787, t = -2.16)
#   education_enrolment =   0.5285 (OLS SE =  0.3292, t =  1.61 | HC1 SE = 0.3440, t =  1.54)
#   internet_use        =   0.0335 (OLS SE =  0.3625, t =  0.09 | HC1 SE = 0.2409, t =  0.14)
#   R-squared           =   0.2940 (Adj R2 = 0.1175, RMSE = 13.6790)
#   10% GDP increase => -12.6983 * log(1.10) = -1.21 percentage points (holding edu & net constant)

# ---- Part E: Robust Standard Errors (HC1) ------------------------------------
coeftest(m2)
coeftest(m2, vcov = vcovHC(m2, type = "HC1"))

modelsummary(
  list("Model 1 (Simple)" = m1, "Model 2 (Controls)" = m2),
  vcov = "HC1",
  stars = TRUE,
  gof_omit = "AIC|BIC|Log.Lik|RMSE"
)

# ---- Part F: Diagnostics & Influential Countries -----------------------------
par(mfrow = c(2, 2))
plot(m2)
par(mfrow = c(1, 1))

dat <- dat |>
  mutate(cooks_d_m2 = cooks.distance(m2))

dat |>
  arrange(desc(cooks_d_m2)) |>
  select(country, iso3c, youth_unemployment, education_enrolment, cooks_d_m2) |>
  head(5)
# Verified Top 5 Cook's D (Model 2):
#   1. Nigeria (NGA)      : 0.419 (high leverage: low edu 44.1% & net 31.9%)
#   2. South Africa (ZAF) : 0.363 (large residual: 59.6% youth unemployment)
#   3. Ghana (GHA)        : 0.134
#   4. Jordan (JOR)       : 0.089
#   5. Mexico (MEX)       : 0.086

# Sensitivity check without South Africa (N = 15):
m2_no_zaf <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + education_enrolment + internet_use,
  data = dat |> filter(iso3c != "ZAF")
)
coeftest(m2_no_zaf, vcov = vcovHC(m2_no_zaf, type = "HC1"))
# Verified Expected Output (N = 15):
#   log_gdp_pc_ppp = -8.9973 (HC1 SE = 5.3006, t = -1.70), R2 = 0.2221, RMSE = 10.4250

# ---- Part G: Sanity Check (Egypt) --------------------------------------------
egy_row <- dat |> filter(iso3c == "EGY")
pred_by_hand <- coef(m1)[1] + coef(m1)[2] * egy_row$log_gdp_pc_ppp
pred_from_r  <- predict(m1, newdata = egy_row)
cat("Egypt predicted youth unemployment (hand vs R):",
    round(pred_by_hand, 3), "vs", round(pred_from_r, 3), "\n")
# Expected: 21.309 vs 21.309 (Actual Egypt = 18.463%, residual = -2.846 pp)

# ---- Part H: Live Rhyme Check (Life Expectancy) ------------------------------
m_rhyme <- lm(life_expectancy ~ log_gdp_pc_ppp, data = dat)
coeftest(m_rhyme, vcov = vcovHC(m_rhyme, type = "HC1"))
summary(m_rhyme)$r.squared
# Verified Expected Output (N = 16):
#   (Intercept)    = 4.5060
#   log_gdp_pc_ppp = 6.9734 (OLS SE = 1.6864, t = 4.13)
#   R-squared      = 0.5498
#   10% higher GDP => +6.9734 * log(1.10) = +0.665 years (~8 months) higher life expectancy
