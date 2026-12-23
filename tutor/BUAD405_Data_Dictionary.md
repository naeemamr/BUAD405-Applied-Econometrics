# BUAD 405 Applied Econometrics — Official Data Dictionary

> Attach this file as the **Knowledge / Reference document** alongside `BUAD405_Tutor_System_Prompt.md` in the BUAD 405 Gemini Skill (or ChatGPT Project). This file grows across the semester as each tutorial is released.

---

## Dataset 1 (Tutorial 2 — Linear Regression): `country_context_2020.csv`

- **Path (relative to `BUAD405.Rproj`):** `data/tutorial02_linear_regression/country_context_2020.csv`
- **Unit of observation (grain):** 1 row = 1 country in the year **2020** (cross-section, **16 countries**, 0 duplicate `iso3c` values, 0 missing values across core model variables).
- **Countries included:** Brazil (`BRA`), Egypt, Arab Rep. (`EGY`), France (`FRA`), Germany (`DEU`), Ghana (`GHA`), India (`IND`), Jordan (`JOR`), Korea, Rep. (`KOR`), Mexico (`MEX`), Morocco (`MAR`), Nigeria (`NGA`), South Africa (`ZAF`), Turkiye (`TUR`), United Kingdom (`GBR`), United States (`USA`), Viet Nam (`VNM`).
- **Source:** World Bank World Development Indicators (WDI) & ILOSTAT (2020 cross-section).

### Columns & Units

| Column name | Type | Unit / Definition | Watch-outs for interpretation |
| :--- | :--- | :--- | :--- |
| `country` | character | Country display name (World Bank spelling, e.g., `"Egypt, Arab Rep."`, `"Turkiye"`, `"Viet Nam"`) | Use `iso3c` for exact filtering to avoid spelling typos. |
| `iso3c` | character | 3-letter ISO country code (`"EGY"`, `"ZAF"`, `"DEU"`, etc.) | Exact column name is `iso3c` (NOT `country_code`). |
| `year` | integer | Reference year (`2020` for all 16 rows) | Single-year cross-section — captures COVID-era 2020 snapshot; no time-series variation. |
| `lastupdated` | date | World Bank API pull date (`2026-07-13`) | Metadata only; do not include in regressions. |
| `population` | numeric | Total population (count of people) | Already numeric (no commas). |
| `gdp_per_capita_ppp` | numeric | GDP per capita, PPP (current international \$) | Strongly right-skewed (`$6,413` to `$67,407`); take natural log `log_gdp_pc_ppp = log(gdp_per_capita_ppp)` before modeling. |
| `life_expectancy` | numeric | Life expectancy at birth (total, years) | Range: `53.1` (Nigeria) to `83.4` (Korea, Rep.). Used for the Tutorial 2 "Rhyme Check". |
| `youth_unemployment` | numeric | Unemployment, youth total (% of total labor force ages 15–24, modeled ILO estimate) | Already measured in **%**. Differences/slopes are **percentage points (pp)**, NOT percent! Notable high values: South Africa (`59.6%`), Jordan (`42.5%`). |
| `CO2_emissions` | numeric | CO2 emissions (metric tons per capita) | Note capital `CO2` in column name. |
| `internet_use` | numeric | Individuals using the Internet (% of population) | Measured in **%** (`31.9%` in Nigeria to `96.5%` in Korea, Rep.). |
| `education_enrolment` | numeric | School enrollment, secondary (% gross) | Can exceed 100% because gross enrollment includes over-age/under-age students (`44.1%` in Nigeria to `114.6%` in UK). |
| `region` | character | World Bank geographic region (6 regions across 16 countries) | Categorical control; check reference level before interpreting dummy coefficients. |
| `capital` | character | Capital city name | Metadata only. |
| `longitude`, `latitude` | numeric | Capital coordinates (degrees) | Metadata only. |
| `income` | character | World Bank income group (`High income`, `Upper middle income`, `Lower middle income`) | Useful for grouping/coloring plots; do not include alongside `log_gdp_pc_ppp` without discussing collinearity. |
| `lending` | character | World Bank lending category (`IBRD`, `IDA`, `Blend`, `Not classified`) | Metadata / grouping variable. |

### Key Derived Variable Created in Tutorial 2
- `log_gdp_pc_ppp <- log(gdp_per_capita_ppp)` — natural logarithm of GDP per capita (PPP).
- **Level–Log Interpretation Rule:** If $Y$ is in level units (e.g., `youth_unemployment` in percentage points) and $X$ is $\ln(\text{GDP per capita})$, then a **10% increase** in GDP per capita is associated with a $\hat{\beta}_1 \times \ln(1.10) \approx 0.0953 \times \hat{\beta}_1$ unit change in $Y$ (for small changes, roughly $\hat{\beta}_1 / 100$ per 1% increase).

---

## Upcoming Datasets (Added Week-by-Week as Tutorials Release)

- **Tutorial 1 — Intro & Descriptive Statistics:** `global_development_intro.csv` (multi-year country panel) — *releasing Week 1*.
- **Tutorial 3 — Logistic Regression:** Polish Companies Bankruptcy dataset (`4year.arff` / CSV) — *releasing Week 3*.
- **Tutorials 4–6 — Multivariate, PCA, Clustering, Factor Analysis & SEM:** Global & Egypt Findex survey microdata + firm financial ratios — *releasing Mid-semester*.
- **Tutorials 7–8 — Time Series Analysis:** EGX 30 daily historical index (2019–present) — *releasing Late-semester*.
- **Special Lab — Quantitative Text Analysis (QTA):** Economic/policy text corpus — *releasing Late-semester*.
