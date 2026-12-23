# Tutorial 2 Cheat Sheet — Linear Regression in R

> Keep this open next to RStudio during Tutorial 2 and Assignment 1.

---

## 1. Core R Commands (BUAD 405 Tidyverse Style)

| Task | R Code | What to Check |
| :--- | :--- | :--- |
| Load CSV cleanly | `dat <- read_csv("data/tutorial02_linear_regression/country_context_2020.csv")` | Check `nrow(dat)` and column names right away. |
| Create log predictor | `dat <- dat \|> mutate(log_gdp_pc_ppp = log(gdp_per_capita_ppp))` | `log()` in R is the **natural log** ($\ln$). |
| Simple OLS | `m1 <- lm(y ~ x, data = dat)` | Inspect `summary(m1)` and `confint(m1)`. |
| Multiple OLS | `m2 <- lm(y ~ x + z1 + z2, data = dat)` | Always justify *why* each control belongs. |
| Robust SEs (HC1) | `coeftest(m2, vcov = vcovHC(m2, type = "HC1"))` | Coefficients stay **identical**; SEs, $t$, and $p$ update. |
| Comparison table | `modelsummary(list(M1 = m1, M2 = m2), vcov = "HC1")` | Compare focal slope & $N$ across specs. |
| Diagnostic plots | `par(mfrow = c(2, 2)); plot(m2)` | Check nonlinearity, fan-shaped variance, leverage. |
| Cook's distance | `cooks.distance(m2)` | Rule of thumb to inspect: $D_i > 4/N$ (here $4/16 = 0.25$). |
| Sensitivity check | `lm(..., data = dat \|> filter(iso3c != "ZAF"))` | Report **with and without**—never delete silently. |

---

## 2. How to Interpret Slopes Without Getting Trapped

| Model Form | Equation | Exact Plain-English Interpretation |
| :--- | :--- | :--- |
| **Level–Level** | $Y = \beta_0 + \beta_1 X$ | A **+1 unit** increase in $X$ is associated with a **$\beta_1$ unit** change in $Y$. |
| **Level–Log** *(Tutorial 2!)* | $Y = \beta_0 + \beta_1 \ln(X)$ | A **+10% increase** in $X$ is associated with a **$\beta_1 \times \ln(1.10) \approx 0.0953\,\beta_1$ unit** change in $Y$ (or $\approx \beta_1 / 100$ per 1% increase). |
| **Log–Level** | $\ln(Y) = \beta_0 + \beta_1 X$ | A **+1 unit** increase in $X$ is associated with roughly a **$100\,\beta_1\%$** change in $Y$. |
| **Log–Log** | $\ln(Y) = \beta_0 + \beta_1 \ln(X)$ | A **+1% increase** in $X$ is associated with a **$\beta_1\%$** change in $Y$ (an elasticity). |

---

## 3. Five Classic Traps ("What This Result Does NOT Mean")

1. **Percent vs. Percentage Points:** If `youth_unemployment` moves from `20%` to `18.8%`, that is a **-1.2 percentage-point** change—NOT a -1.2% change!
2. **Association ≠ Causation:** A cross-section of 16 countries in 2020 cannot prove higher GDP *causes* lower youth unemployment (institutions, demographics, and COVID shocks confound both). Use *"is associated with"* / *"holding controls constant"*.
3. **Robust SEs don't fix bias:** `vcovHC(..., type = "HC1")` corrects standard errors for heteroskedasticity—it does **not** fix omitted-variable bias or reverse causality.
4. **High $R^2$ ≠ Good causal model:** Adding controls always raises $R^2$, even if a variable is a bad control or the sample is tiny ($N = 16$).
5. **High Cook's D ≠ Automatic deletion:** South Africa (`59.6%`) and Nigeria (`44.1%` enrolment) are real economies, not typos. Inspect, explain why they have leverage/residuals, and show a sensitivity check.
