# ==============================================================================
# BUAD 405 Applied Econometrics — Tutorial 2: Linear Regression in R
# Starter Script — Fill in the blanks marked ___
#
# BEFORE YOU CODE:
# 1. Open BUAD405.Rproj in RStudio (never use setwd()).
# 2. Spend 5 minutes with the interactive "See Theory" Linear Regression lab
#    on the Course Hub so the slope, robust SEs, and outliers feel visual first.
# 3. Open the BUAD 405 Socratic AI Tutor if you get stuck — ask for hints,
#    not full answers.
# ==============================================================================

library(dplyr)        # data wrangling with the native pipe |>
library(readr)        # clean CSV reading
library(ggplot2)      # scatter plots and regression lines
library(lmtest)       # coeftest() for robust inference
library(sandwich)     # vcovHC() heteroskedasticity-robust standard errors
library(broom)        # tidy() model summaries
library(modelsummary) # clean side-by-side model comparison tables


# ---- Part 0: "Show Twice" — See a 6-country toy table first ------------------
# Always inspect a tiny slice you can read by eye before trusting a full model.

dat <- read_csv("data/tutorial02_linear_regression/___", show_col_types = FALSE) |>
  mutate(
    log_gdp_pc_ppp = log(___) # natural log of GDP per capita (PPP)
  )

# Pull 6 familiar economies so every row fits on one screen
toy <- dat |>
  filter(iso3c %in% c("EGY", "DEU", "GHA", "ZAF", "BRA", "USA")) |>
  select(country, iso3c, gdp_per_capita_ppp, log_gdp_pc_ppp, youth_unemployment)

print(toy)

# Quick eyeball check (answer in comments):
# - Compare Germany (DEU) and South Africa (ZAF): which has higher GDP, and
#   which has higher youth unemployment?
#   Answer:
# - Where does Egypt (EGY) sit compared to Ghana (GHA) and Brazil (BRA)?
#   Answer:


# ---- Part A: Verify the full dataset (grain, duplicates, missing values) -----

nrow(dat)                              # how many countries?
sum(duplicated(dat$___))               # check for duplicate iso3c country codes
colSums(is.na(dat))                    # check missingness in every column
summary(dat |> select(gdp_per_capita_ppp, youth_unemployment,
                      education_enrolment, internet_use))

# Answer in comments:
# 1. What does one row represent, and what year is this snapshot from?
#    Answer:
# 2. How many complete observations are available for our models?
#    Answer:


# ---- Part B: Visualize the focal relationship --------------------------------

ggplot(dat, aes(x = ___, y = youth_unemployment, label = iso3c)) +
  geom_point(size = 3, color = "#1f6f5b") +          # one dot per country
  geom_smooth(method = "lm", se = TRUE,              # fitted OLS line + 95% band
              color = "#c8553d", fill = "#c8553d", alpha = 0.15) +
  geom_text(vjust = -0.8, size = 3.2) +              # label each country by iso3c
  labs(
    title = "Youth Unemployment vs. Log GDP per Capita (16 Countries, 2020)",
    subtitle = "Cross-sectional association — not a causal relationship",
    x = "Log GDP per capita, PPP (natural log)",
    y = "Youth unemployment rate (%)"
  ) +
  theme_minimal(base_size = 12)

# Answer in comments:
# 1. Describe the direction and strength of the line.
#    Answer:
# 2. Which 2 countries sit far ABOVE the regression line?
#    Answer:
# 3. Does this scatter plot prove that higher GDP causes lower youth unemployment?
#    Answer:


# ---- Part C: Model 1 — Simple Linear Regression (Level-Log) ------------------

m1 <- lm(youth_unemployment ~ ___, data = dat)
summary(m1)
confint(m1)

# Answer in comments:
# 1. Interpret the slope on log_gdp_pc_ppp for a 10% increase in GDP per capita
#    (Hint: b1 * log(1.10)). Watch your units: PERCENT or PERCENTAGE POINTS?
#    Answer:
# 2. Does the 95% confidence interval include 0? What does that tell you?
#    Answer:
# 3. Is the intercept economically meaningful here? Why or why not?
#    Answer:


# ---- Part D: Model 2 — Add Theoretically Justified Controls ------------------
# Hold secondary school enrolment and internet use constant.

m2 <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + ___ + ___,
  data = dat
)
summary(m2)
confint(m2)

# Answer in comments:
# 1. Why did the slope on log_gdp_pc_ppp jump from roughly -4.3 to -12.7?
#    (Think about omitted-variable bias!)
#    Answer:
# 2. Why did R-squared increase — and does higher R-squared prove causation?
#    Answer:


# ---- Part E: Heteroskedasticity-Robust Standard Errors (HC1) -----------------
# Compare conventional OLS standard errors against robust (HC1) standard errors.

coeftest(m2)                                        # conventional OLS SEs
coeftest(m2, vcov = vcovHC(m2, type = "___"))       # robust HC1 SEs

# Clean side-by-side table comparing Model 1 and Model 2 (with HC1 SEs)
modelsummary(
  list("Model 1 (Simple)" = m1, "Model 2 (Controls)" = m2),
  vcov = "HC1",
  stars = TRUE,
  gof_omit = "AIC|BIC|Log.Lik|RMSE"
)

# Answer in comments:
# 1. Did ANY coefficient estimate change when switching to HC1? What DID change?
#    Answer:
# 2. Why might error variance differ across economies like Nigeria, Egypt, and Germany?
#    Answer:


# ---- Part F: Diagnostics & Influential Observations --------------------------

par(mfrow = c(2, 2))
plot(___)                                           # 4 standard diagnostic plots
par(mfrow = c(1, 1))

# Compute Cook's distance and inspect the top 5 most influential countries
dat <- dat |>
  mutate(cooks_d_m2 = cooks.distance(m2))

dat |>
  arrange(desc(cooks_d_m2)) |>
  select(country, iso3c, youth_unemployment, education_enrolment, cooks_d_m2) |>
  head(5)

# Sensitivity check: re-estimate Model 2 WITHOUT South Africa (ZAF) — do NOT overwrite dat!
m2_no_zaf <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + education_enrolment + internet_use,
  data = dat |> filter(iso3c != "___")
)
coeftest(m2_no_zaf, vcov = vcovHC(m2_no_zaf, type = "HC1"))

# Answer in comments:
# 1. Which two countries have the highest Cook's distance in Model 2?
#    Answer:
# 2. How much does the slope on log_gdp_pc_ppp move when South Africa is excluded?
#    Answer:
# 3. Should we delete South Africa from our main analysis? Explain in 2 sentences.
#    Answer:


# ==============================================================================
# ---- Part G: Course Verification & Policy Communication ----------------------
# ==============================================================================

# --- SANITY CHECK ---
# Verify one predicted value by hand (Egypt, EGY) using coef(m1), and confirm
# it matches predict(m1) for Egypt.
egy_row <- dat |> filter(iso3c == "EGY")
pred_by_hand <- coef(m1)[1] + coef(m1)[2] * egy_row$___
pred_from_r  <- predict(m1, newdata = egy_row)
cat("Egypt predicted youth unemployment (hand vs R):",
    round(pred_by_hand, 3), "vs", round(pred_from_r, 3), "\n")
cat("Egypt actual youth unemployment:", egy_row$youth_unemployment, "\n")

# --- WHAT THIS DOES NOT PROVE ---
# Write 2 sentences stating (a) the biggest limitation of this 16-country 2020
# cross-section, and (b) one thing you CANNOT claim from Model 2.
# Answer:
#

# --- POLICY BRIEF (<= 150 words) ---
# Brief an economic policymaker: state the comparison, magnitude (in percentage
# points for a 10% GDP increase), uncertainty, sample & year (16 countries, 2020),
# avoid causal verbs, and suggest one concrete next analysis (e.g., panel data).
# Answer:
#


# ==============================================================================
# ---- Part H: LIVE "RHYME CHECK" (Last 5 Minutes of Tutorial) -----------------
# Same regression workflow, brand-new outcome: life_expectancy (years).
# Run it yourself without copying from Model 1 blindly!
# ==============================================================================

m_rhyme <- lm(___ ~ log_gdp_pc_ppp, data = dat)
coeftest(m_rhyme, vcov = vcovHC(m_rhyme, type = "HC1"))
summary(m_rhyme)$r.squared

# Answer in 2 lines:
# - A 10% higher GDP per capita is associated with how many extra years of life expectancy?
# - How does R-squared compare to the youth_unemployment model?
# Answer:
