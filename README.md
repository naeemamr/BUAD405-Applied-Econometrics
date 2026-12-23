# BUAD 405 — Applied Econometrics

> **See the theory. Run the code. Question the result.**
> Practical RStudio labs, interactive browser-based "See Theory" sandboxes, a free Socratic AI Tutor, and standardized TA runbooks for BUAD 405 Applied Econometrics.

- **Live Course Hub (GitHub Pages):** https://naeemamr.github.io/BUAD405-Applied-Econometrics/
- **Flagship Demo — Interactive Linear Regression Lab:** https://naeemamr.github.io/BUAD405-Applied-Econometrics/labs/linear-regression.html
- **Socratic AI Tutor Setup (Free Gemini Skills / ChatGPT Projects):** https://naeemamr.github.io/BUAD405-Applied-Econometrics/tutor.html
- **1-Page Doctor & TA Team Delivery Proposal:** https://naeemamr.github.io/BUAD405-Applied-Econometrics/pitch.html

---

## Quickstart for Students (RStudio on Uni Lab PCs & Home Laptops)

1. Download (Code → Download ZIP) or clone this repository to your computer.
2. Double-click **`BUAD405.Rproj`** to open RStudio (always open the `.Rproj` file first—never use `setwd()`).
3. Open **`00_setup.R`** and click **Source** once to verify all required R packages.
4. Set up the free **[BUAD 405 Socratic AI Tutor](tutor/BUAD405_Tutor_System_Prompt.md)** before starting your first tutorial.
5. Open this week's interactive HTML lab on the Course Hub, then work through the starter script inside `tutorials/`.

*(Optional 1–2 Python labs later in the semester launch directly in Google Colab—no local Python installation required.)*

---

## Repository Layout

| Path | What's inside |
| :--- | :--- |
| `BUAD405.Rproj` | RStudio Project file ensuring relative file paths work identically on every PC. |
| `00_setup.R` | Lean, lab-PC-safe package installer and environment health check. |
| `docs/` | GitHub Pages Course Hub (`index.html`, interactive `labs/`, `tutor.html`, printable `pitch.html`). |
| `tutor/` | Canonical Socratic AI Tutor system prompt (`BUAD405_Tutor_System_Prompt.md`) and grounded `BUAD405_Data_Dictionary.md`. |
| `data/` | Clean datasets organized by tutorial (`tutorial02_linear_regression/country_context_2020.csv`). |
| `tutorials/` | Reproducible starter scripts (`.R`), verified TA solutions, and 1-page cheat sheets — released rolling week-by-week. |
| `ta-guides/` | Standardized 50-minute TA Runbooks for all 4 TAs and the 1-page Course Delivery Proposal. |

---

## Rolling Module Status

| Module | Topic | Stack | Status |
| :--- | :--- | :--- | :--- |
| **Tutorial 1** | Economic Data & Descriptive Foundations | RStudio | Releasing Week 1 |
| **Tutorial 2** | **Linear Regression, HC1 Robust SEs & Diagnostics** | **RStudio + HTML Lab** | **LIVE DEMO** |
| **Tutorial 3** | Logistic Regression (Polish Bankruptcy) | RStudio + HTML Lab | Rolling |
| **Tutorials 4–6** | Multivariate, PCA, Clustering, Factor Analysis & SEM (Findex) | RStudio / Colab | Rolling |
| **Tutorial 7** | Time Series Foundations (EGX 30) | RStudio / Colab | Rolling |
| **Special Lab** | Quantitative Text Analysis (QTA) | RStudio / Colab | Rolling |
