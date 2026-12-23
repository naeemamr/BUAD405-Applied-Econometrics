# TA Runbook — Tutorial 2: Linear Regression in R (50-Minute Standardized Guide)

> **For all 4 BUAD 405 TAs:** Use this exact flow so all 8–12 sections experience the same visual demo, RStudio workflow, and live check-out.
> **Pre-lab check (2 min before class):** Open the Course Hub (`docs/labs/linear-regression.html`) on the projector AND open `BUAD405.Rproj` in RStudio.

---

## Minute-by-Minute Class Flow (50 Minutes)

| Time | Phase | Exact TA Action | Key Student Takeaway |
| :--- | :--- | :--- | :--- |
| **00–10 min** | **"See Theory" Live Demo** *(Projector — Interactive HTML Lab)* | 1. Open **Tab 1 (Move the OLS Line)**: crank **Heteroskedasticity** up and toggle **HC1 Robust SEs**—ask: *"Did the red slope move?"* (No! Only the SE/CI!)<br>2. Open **Tab 2 (Real BUAD 405 Data)**: hover **Egypt** (`18.5%`), then **click South Africa (`59.6%`)** to toggle it off and on—watch the slope & RMSE jump! | Students *see* OLS, robust SEs, and influential points before touching R code. |
| **10–15 min** | **Part 0 & A: Toy Slice & Data Check** *(RStudio)* | Have students open `BUAD405.Rproj` → `tutorial02_starter.R`. Run `toy` (6 countries) first. Confirm `nrow = 16`, `0` duplicates on `iso3c`, `0` NAs. | Always inspect a small table by eye before running `lm()`. |
| **15–28 min** | **Parts B–D: Plot, Model 1 & Model 2** *(RStudio + Tutor on Call)* | Students fill in `___` blanks. Remind them: if stuck, ask the **BUAD 405 AI Tutor** for a hint first. Pause at **Model 2** and put both slopes on the board: `-4.31` → `-12.70`! | Adding `education_enrolment` + `internet_use` nearly triples the focal slope (**omitted-variable bias**!). |
| **28–40 min** | **Parts E–F: HC1 Robust SEs & Cook's D** *(RStudio)* | Run `coeftest(m2, vcov = vcovHC(m2, type = "HC1"))` and `cooks.distance(m2)`. Compare Model 2 with vs. without South Africa (`-12.70` → `-9.00`). | Never delete real countries automatically; report a sensitivity check. |
| **40–45 min** | **Part G: Sanity Check & Traps** | Walk through Egypt's hand-calculated prediction (`21.31%` vs actual `18.46%`) and ask 2 students to read their *"What This Does NOT Prove"* sentence aloud. | Always verify one number independently; no causal verbs on cross-sections. |
| **45–50 min** | **Part H: Live "Rhyme Check"** *(Exit Ticket)* | Students run `lm(life_expectancy ~ log_gdp_pc_ppp, data = dat)` on their own and write 2 lines interpreting a +10% GDP change. | Immediate proof of real understanding (impossible to bluff). |

---

## Verified Reference Numbers (Keep Open While Walking the Room)

- **Sample:** `N = 16` countries (2020), `0` duplicates, `0` missing values.
- **Model 1 (`youth_unemployment ~ log_gdp_pc_ppp`):**
  - $\hat{\beta}_1 = -4.314$ | OLS SE = `4.549` ($t = -0.95$) | HC1 SE = `3.477` ($t = -1.24$) | $R^2 = 0.060$
  - +10% GDP per capita → `-0.41` **percentage points** (imprecise; CI crosses 0).
- **Model 2 (`+ education_enrolment + internet_use`):**
  - $\hat{\beta}_1 = -12.698$ | OLS SE = `6.608` ($t = -1.92$) | HC1 SE = `5.879` ($t = -2.16$) | $R^2 = 0.294$
  - `education_enrolment`: `+0.529` (HC1 SE = `0.344`) | `internet_use`: `+0.034` (HC1 SE = `0.241`)
  - +10% GDP per capita → `-1.21` **percentage points**, holding secondary enrolment and internet use constant.
- **Top Cook's Distance (Model 2):** `1. Nigeria (0.419)` (high leverage), `2. South Africa (0.363)` (large residual).
- **Sensitivity Check (Model 2 without ZAF, `N = 15`):** $\hat{\beta}_1 = -8.997$ (HC1 SE = `5.301`), $R^2 = 0.222$, RMSE drops `13.68` → `10.43`.
- **Sanity Check (Egypt in Model 1):** Predicted = `21.31%`, Actual = `18.46%` (residual = `-2.85` pp).
- **Live Rhyme Check (`life_expectancy ~ log_gdp_pc_ppp`):** $\hat{\beta}_1 = +6.973$ (OLS SE = `1.686`, $t = 4.13$), $R^2 = 0.550$. A +10% higher GDP per capita is associated with **+0.66 years (~8 months)** higher life expectancy.

---

## Top 3 Student Mistakes to Catch Immediately

1. **"A 10% rise in GDP reduces youth unemployment by 1.21%."** → **Fix:** It is **1.21 percentage points** (youth unemployment is already measured in %).
2. **"Error: cannot open file 'data/...' — No such file or directory."** → **Fix:** They opened the `.R` file directly instead of opening **`BUAD405.Rproj`** first! Have them click *File → Open Project → BUAD405.Rproj*.
3. **"South Africa is an outlier so I deleted it and now my model is better."** → **Fix:** Deleting inconvenient real-world economies biases the story. Keep all 16 countries in the main table and present the `N = 15` check alongside it.
