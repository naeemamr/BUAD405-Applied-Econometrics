# BUAD 405 — Applied Econometrics 📊

Real talk: most people dread econometrics because it usually gets taught like a wall of Greek letters (`β`, `ε`, `σ²`, `HC1`) and random R errors that make zero sense.

We're doing this differently. In these labs, you'll **see how a model moves first**, run **clean, reproducible R code** in RStudio, and use a **free Socratic AI Tutor** that helps you actually understand what's happening instead of blindly copy-pasting code that breaks in class.

---

### Start Here (2 Minutes)

- **[Interactive Linear Regression Demo (Live in Browser)](https://naeemamr.github.io/BUAD405-Applied-Econometrics/)** — drag data points around, break the regression line, and tap *any* symbol (`β̂₁`, `SE`, `HC1`, `p-value`, `R²`, `Cook's D`) for an instant plain-English explainer.
- **[Set Up Your Free Socratic AI Tutor](https://naeemamr.github.io/BUAD405-Applied-Econometrics/tutor.html)** — 60-second setup on Google Gemini or ChatGPT Free.
- **[Linear Regression Demo Folder (`demo/`)](demo/)** — starter R script, real 2020 World Bank dataset, and a 1-page cheat sheet.

---

### First Time on RStudio? (4 Steps, No Path Headaches)

1. Click the green **`<> Code` → `Download ZIP`** button at the top of this page and unzip the folder anywhere on your PC.
2. Double-click **`BUAD405.Rproj`** to open RStudio. *(Golden rule: always open the `.Rproj` file first — never double-click a loose `.R` script, and never touch `setwd()`.)*
3. Open **`00_setup.R`** and hit **Source** once. It checks/installs the packages we use and prints a green-light health check.
4. Open **`demo/starter.R`** and start exploring.

---

### What's in This Repo

```text
BUAD405-Applied-Econometrics/
├── BUAD405.Rproj          # Open RStudio using THIS file every time
├── 00_setup.R             # Run once to check & install core R packages
├── demo/                  # Linear Regression demo (data + starter R script + cheat sheet)
├── tutor/                 # Socratic AI Tutor prompt + data dictionary (100% free)
└── docs/                  # Powers the live interactive web demos
```

> **Quick vibe check on AI in this course:** Yes, you can use AI. No, copy-pasting a full script you can't explain won't save you in lab. Use the [`tutor/`](tutor/) prompt so AI acts like a chill 24/7 TA — giving hints, decoding red Console errors, and keeping you sharp for live lab checks.
