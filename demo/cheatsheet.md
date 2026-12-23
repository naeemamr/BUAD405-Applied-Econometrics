# Linear Regression Cheat Sheet (Plain English Edition)

Keep this open next to RStudio whenever the Greek letters start blurring together.

---

## 1. The Symbol Decoder

| Symbol / Term | Plain-English Translation |
| :--- | :--- |
| **`OLS`** | *Ordinary Least Squares* — finds the one line that minimizes the total area of the squared-error boxes `(y − ŷ)²`. |
| **`β̂₀`** *(Intercept)* | Predicted `Y` when `X = 0`. Often meaningless on its own (nobody has `log(GDP) = 0`). |
| **`β̂₁`** *(Slope)* | How much `Y` moves when `X` increases by 1 unit (holding other controls constant). |
| **`SE`** *(Standard Error)* | How noisy/wobbly your slope estimate is if you re-sampled the data. Smaller = more precise. |
| **`HC1`** *(Robust SE)* | Standard error fix when scatter spread fans out (heteroskedasticity). **Never changes `β̂₁`** — only updates `SE`, `t`, `p`, and `CI`. |
| **`t-stat`** | Signal-to-noise ratio: `β̂₁ / SE`. Rough mental rule: `|t| > 2` means the slope stands out from noise. |
| **`p-value`** | Probability of seeing a slope this extreme *if the true slope were actually 0*. Small `p` (< 0.05) = unlikely to be pure luck — **NOT** proof of causation! |
| **`R²`** | Share of `Y`'s variation explained by the model (`0` to `1`). Always goes up when you add variables, so never chase `R²` blindly. |
| **`RMSE`** | Average size of a typical prediction miss, measured in the same units as `Y`. |
| **`Cook's D`** | Measures how much ONE observation pulls the whole regression line. Inspect anything above `4 / n` (`0.25` when `n = 16`). |
| **`OVB`** | *Omitted-Variable Bias* — when a missing variable affects both `X` and `Y`, warping your simple slope. |
| **`pp`** | *Percentage points* — a drop from `20%` to `18.8%` is `-1.2 pp`, NOT `-1.2%`! |

---

## 2. The 6 R Lines You Actually Need

```r
# Load CSV & create natural log of GDP
dat <- read_csv("demo/country_context_2020.csv", show_col_types = FALSE) |>
  mutate(log_gdp_pc_ppp = log(gdp_per_capita_ppp))

# Run simple & multiple OLS
m1 <- lm(youth_unemployment ~ log_gdp_pc_ppp, data = dat)
m2 <- lm(youth_unemployment ~ log_gdp_pc_ppp + education_enrolment + internet_use, data = dat)

# Compare conventional vs. HC1 robust SEs
coeftest(m2, vcov = vcovHC(m2, type = "HC1"))

# Side-by-side table
modelsummary(list(Simple = m1, Controls = m2), vcov = "HC1")

# Top influential countries (Cook's D)
dat |> mutate(cooks_d = cooks.distance(m2)) |> arrange(desc(cooks_d)) |> head(5)
```

---

## 3. Reading Level–Log Slopes Without Messing Up

In `youth_unemployment ~ log_gdp_pc_ppp`:
- **Formula for +10% higher GDP:** `β̂₁ × ln(1.10) ≈ β̂₁ × 0.0953`
- **Example (`β̂₁ = -12.70`):** `-12.70 × 0.0953 = -1.21` → *"A 10% higher GDP per capita is associated with **1.21 percentage points** lower youth unemployment, holding education and internet constant."*

---

## 4. Don't Say These 4 Things in Your Write-Up
1. ❌ *"Reduces youth unemployment by 1.21%"* → ✅ **"...by 1.21 percentage points (pp)"**
2. ❌ *"Higher GDP causes lower unemployment"* → ✅ **"...is associated with..."**
3. ❌ *"HC1 fixed the bias in my slope"* → ✅ **"HC1 adjusted the standard error; the slope stayed identical."**
4. ❌ *"South Africa was an outlier so I deleted it"* → ✅ **"I kept South Africa and ran a sensitivity check without it."**
