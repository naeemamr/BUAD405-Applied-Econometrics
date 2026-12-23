# BUAD 405 Data Dictionary (Demo)

> Attach this file as the **Knowledge / Reference** file alongside `prompt.md` so the Tutor uses our exact file paths, column names, and units.

## `demo/country_context_2020.csv`

- **What one row is:** 1 country in **2020** (`N = 16` countries, `0` duplicate `iso3c` codes, `0` missing values in core columns).
- **Countries (16):** Brazil (`BRA`), Egypt, Arab Rep. (`EGY`), France (`FRA`), Germany (`DEU`), Ghana (`GHA`), India (`IND`), Jordan (`JOR`), Korea, Rep. (`KOR`), Mexico (`MEX`), Morocco (`MAR`), Nigeria (`NGA`), South Africa (`ZAF`), Turkiye (`TUR`), United Kingdom (`GBR`), United States (`USA`), Viet Nam (`VNM`).
- **Source:** World Bank World Development Indicators (WDI) & ILOSTAT (2020 cross-section).

| Column | Type | What it measures | Quick watch-out |
| :--- | :--- | :--- | :--- |
| `country` | text | World Bank country name | Filter with `iso3c` instead to avoid typos (`"Egypt, Arab Rep."`, `"Turkiye"`). |
| `iso3c` | text | 3-letter country code (`"EGY"`, `"ZAF"`, `"DEU"`) | Exact name is `iso3c` (NOT `country_code`). |
| `year` | int | `2020` for all 16 rows | Single COVID-year cross-section — not panel data. |
| `population` | num | Total population | Already clean numeric. |
| `gdp_per_capita_ppp` | num | GDP per capita, PPP (current international $) | Skewed (`$6.4k`–`$67.4k`); take `log_gdp_pc_ppp = log(gdp_per_capita_ppp)`. |
| `youth_unemployment` | num | Youth unemployment (% of labor force ages 15–24) | Already in **%**, so changes are **percentage points (pp)**! High values: `ZAF` (59.6%), `JOR` (42.5%). |
| `education_enrolment` | num | Secondary school enrollment (% gross) | Can exceed 100% (gross ratio). Low value: `NGA` (44.1%). |
| `internet_use` | num | Individuals using the Internet (% of population) | Measured in % (`31.9%` in `NGA` to `96.5%` in `KOR`). |
| `life_expectancy` | num | Life expectancy at birth (years) | `53.1` (`NGA`) to `83.4` (`KOR`). Used in the live Rhyme Check. |
| `CO2_emissions` | num | CO2 emissions (metric tons per capita) | Capital `CO2`. |
| `region`, `income`, `lending` | text | World Bank groupings | Useful for coloring plots or grouping. |

### Level–Log Quick Math
When modeling $Y \sim \ln(X)$: a **+10% higher** $X$ is associated with a $\hat{\beta}_1 \times \ln(1.10) \approx 0.0953 \times \hat{\beta}_1$ unit change in $Y$.
