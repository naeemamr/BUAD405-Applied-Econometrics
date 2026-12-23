# ==============================================================================
# BUAD 405 Applied Econometrics — Linear Regression Demo (RStudio)
# Starter Script — Fill in the blanks marked ___
#
# Quick checklist before you start:
# 1. Did you open RStudio via BUAD405.Rproj? (Never use setwd()!)
# 2. Played with the Interactive Linear Regression Lab in your browser yet?
# 3. Stuck on a red error? Ask the BUAD 405 Socratic Tutor for a hint.
# ==============================================================================

library(dplyr)        # data wrangling with the pipe |>
library(readr)        # clean CSV import
library(ggplot2)      # scatter plots + regression lines
library(lmtest)       # coeftest() for robust inference
library(sandwich)     # vcovHC() for HC1 robust standard errors
library(broom)        # tidy() model output
library(modelsummary) # side-by-side comparison tables


# ---- Step 0: Look at 6 countries first (so you can sanity-check by eye) ------

dat <- read_csv("demo/___", show_col_types = FALSE) |>
  mutate(
    log_gdp_pc_ppp = log(___) # natural log of GDP per capita (PPP)
  )

toy <- dat |>
  filter(iso3c %in% c("EGY", "DEU", "GHA", "ZAF", "BRA", "USA")) |>
  select(country, iso3c, gdp_per_capita_ppp, log_gdp_pc_ppp, youth_unemployment)

print(toy)

# Quick eyeball check:
# - Compare Germany (DEU) vs. South Africa (ZAF): what jumps out immediately?
#   Answer:
# - Where does Egypt (EGY) sit compared to Ghana (GHA) and Brazil (BRA)?
#   Answer:


# ---- Step 1: Check the full table (rows, duplicates, missing values) ---------

nrow(dat)                      # how many countries?
sum(duplicated(dat$___))       # any duplicate iso3c codes?
colSums(is.na(dat))            # any missing values?


# ---- Step 2: Plot it before you model it -------------------------------------

ggplot(dat, aes(x = ___, y = youth_unemployment, label = iso3c)) +
  geom_point(size = 3.2, color = "#e03e6d") +
  geom_smooth(method = "lm", se = TRUE, color = "#ff9f43", fill = "#ff9f43", alpha = 0.16) +
  geom_text(vjust = -0.85, size = 3.2) +
  labs(
    title = "Youth Unemployment vs. Log GDP per Capita (16 Countries, 2020)",
    subtitle = "Cross-sectional association — NOT proof of causation",
    x = "Log GDP per capita, PPP (natural log)",
    y = "Youth unemployment rate (%)"
  ) +
  theme_minimal(base_size = 12)

# Quick read:
# - Which 2 countries sit WAY above the orange line?
#   Answer:


# ---- Step 3: Model 1 — Simple OLS (Level-Log) --------------------------------

m1 <- lm(youth_unemployment ~ ___, data = dat)
summary(m1)
confint(m1)

# Translate the slope into plain English:
# - If GDP per capita is 10% higher (b1 * log(1.10)), how does youth unemployment change?
# - Watch the unit: PERCENT or PERCENTAGE POINTS (pp)?
#   Answer:


# ---- Step 4: Model 2 — Add Controls (Watch the Omitted-Variable Plot Twist) --

m2 <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + ___ + ___,
  data = dat
)
summary(m2)
confint(m2)

# Answer in 1-2 lines:
# - Why did the slope on log_gdp_pc_ppp jump from roughly -4.3 to -12.7 once we
#   held education_enrolment and internet_use constant?
#   Answer:


# ---- Step 5: Robust Standard Errors (HC1) ------------------------------------

coeftest(m2)                                        # conventional OLS SEs
coeftest(m2, vcov = vcovHC(m2, type = "___"))       # robust HC1 SEs

modelsummary(
  list("Model 1 (Simple)" = m1, "Model 2 (Controls)" = m2),
  vcov = "HC1",
  stars = TRUE,
  gof_omit = "AIC|BIC|Log.Lik|RMSE"
)

# Answer in 1 line:
# - Did ANY slope (beta) change when you switched to HC1? What DID change?
#   Answer:


# ---- Step 6: Diagnostics & The South Africa Test (Cook's D) ------------------

par(mfrow = c(2, 2))
plot(___)
par(mfrow = c(1, 1))

dat <- dat |>
  mutate(cooks_d = cooks.distance(m2))

dat |>
  arrange(desc(cooks_d)) |>
  select(country, iso3c, youth_unemployment, education_enrolment, cooks_d) |>
  head(5)

# Sensitivity check: re-run Model 2 WITHOUT South Africa (do NOT overwrite dat!)
m2_no_zaf <- lm(
  youth_unemployment ~ log_gdp_pc_ppp + education_enrolment + internet_use,
  data = dat |> filter(iso3c != "___")
)
coeftest(m2_no_zaf, vcov = vcovHC(m2_no_zaf, type = "HC1"))

# Answer in 2 lines:
# - Which 2 countries have the biggest Cook's D, and should we delete South Africa?
#   Answer:


# ---- Step 7: Sanity Check + What This Does NOT Prove -------------------------

# Verify Egypt's Model 1 prediction BY HAND and check it matches predict(m1):
egy <- dat |> filter(iso3c == "EGY")
pred_hand <- coef(m1)[1] + coef(m1)[2] * egy$___
pred_r    <- predict(m1, newdata = egy)
cat("Egypt predicted (hand vs R):", round(pred_hand, 3), "vs", round(pred_r, 3), "\n")
cat("Egypt actual:", egy$youth_unemployment, "\n")

# --- WHAT THIS DOES NOT PROVE ---
# Write 2 crisp sentences: what is the #1 limitation of this 16-country 2020 snapshot,
# and what is one claim you are NOT allowed to make from Model 2?
# Answer:
#


# ---- Step 8: Live 5-Min "Rhyme Check" (Try a Brand-New Outcome!) -------------
# Same move, new variable: life_expectancy (years).

m_life <- lm(___ ~ log_gdp_pc_ppp, data = dat)
coeftest(m_life, vcov = vcovHC(m_life, type = "HC1"))
summary(m_life)$r.squared

# In 2 lines: a +10% higher GDP per capita is linked to how many extra years of life?
# How does R-squared compare to youth_unemployment?
# Answer:
