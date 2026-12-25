# BUAD 405 — Applied Econometrics

Real talk: most people dread econometrics because it usually gets taught like a wall of Greek letters (`β`, `ε`, `HC1`, `p-value`) and random R errors.

Here's how we run labs instead:
1. **See the theory live** — before touching code, we open that week's interactive HTML page (no boring slides) and break the model visually.
2. **Read & fill the R script together** — we open the blanked starter script in **Posit.Cloud**, walk through every line in plain English, and fill in the missing blanks together.
3. **Own your work on GitHub** — you fork this repo once, do your tutorials and assignments inside your own fork on Posit.Cloud, and push your finished work so your TA grades it straight from your repo.

- **[Open the Interactive Tutorials Hub (GitHub Pages)](https://naeemamr.github.io/BUAD405-Applied-Econometrics/)**
- **[Socratic AI Tutor Setup (`tutor/`)](tutor/README.md)**

---

## First-Time Setup: Fork + Posit.Cloud (3 Minutes, Do Once)

You'll use **one single fork** and **one single Posit.Cloud project** for the entire semester — don't make a new project every week.

1. **Fork this repo:** Click the **`Fork`** button at the top-right of this GitHub page → click **Create fork**. *(You now have your own personal copy at `github.com/<your-username>/BUAD405-Applied-Econometrics`.)*
2. **Open it in Posit.Cloud:** Log in to **[posit.cloud](https://posit.cloud)** → click **New Project** → **New Project from Git Repository** → paste **your fork's URL** (not the class repo URL!).
3. **Run setup once:** Inside Posit.Cloud, open **`00_setup.R`** and click **Source**. It checks and installs every R package we need.
4. **Check your Git connection:** Every time you finish a lab or assignment, commit and push from Posit.Cloud's **Git** pane straight to your fork.

### Getting New Tutorials Each Week
Whenever your TA posts a new week's dataset and starter script:
1. Open **your fork** on GitHub and click **`Sync fork` → `Update branch`**.
2. In Posit.Cloud, click the blue **Pull ↓** arrow in the **Git** pane. The new files appear automatically.

---

## Submitting Your Work (How Grading Works)

Your TA checks and grades your work **directly from your GitHub fork** — so if it isn't pushed to your fork, it isn't submitted.

- **In-lab tutorials (`submissions/tutorials/`):** After we fill in the starter script together in lab, save a renamed copy in `submissions/tutorials/` and push it to your fork (`tutorial01_yourname_ID.R`). Keeping your lab scripts in your fork is strongly recommended — it builds your own cheat sheet for assignments and exams.
- **Graded assignments (`submissions/assignments/`):** Complete your assignment inside your fork, save your final renamed script in `submissions/assignments/` (`assignment01_yourname_ID.R`), and **commit + push before the deadline**.

| What you're submitting | File naming pattern (lowercase, no spaces) | Folder in your fork |
| :--- | :--- | :--- |
| Tutorial script | `tutorial01_yourname_ID.R` | `submissions/tutorials/` |
| Assignment script | `assignment01_yourname_ID.R` | `submissions/assignments/` |

*(Tip: Don't overwrite the blank starter script in `scripts/` — make a renamed copy inside `submissions/`.)*

---

## The 12 Tutorials & Interactive HTML Pages

Every tutorial has an interactive HTML visual guide (linked below as each week opens, and also connected inside the **[Central Tutorials Hub](https://naeemamr.github.io/BUAD405-Applied-Econometrics/)** so you can jump between any unlocked tutorials directly).

| # | Tutorial Topic | Environment | Interactive HTML |
| :---: | :--- | :---: | :--- |
| **01** | Intro to Applied Econometrics & Descriptive Foundations | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **02** | Linear Regression: OLS, Robust SEs & Diagnostics | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **03** | Logistic Regression: Binary Outcomes, Odds & Probabilities | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **04** | Multivariate Data Analysis & Correlation Structures | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **05** | Generalized Linear Models (GLMs): Link Functions & Counts | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **06** | Principal Component Analysis (PCA) | R / Colab | `<!-- paste link when due -->` *Coming soon* |
| **07** | Cluster Analysis: Hierarchical & K-Means | R / Colab | `<!-- paste link when due -->` *Coming soon* |
| **08** | Factor Analysis: Latent Constructs & Rotation | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **09** | Structural Equation Models (SEM) | R (Posit.Cloud) | `<!-- paste link when due -->` *Coming soon* |
| **10** | Time-Series Analysis I: Trends, Stationarity & ACF (EGX 30) | R / Colab | `<!-- paste link when due -->` *Coming soon* |
| **11** | Time-Series Analysis II: Dynamic Models & Forecasting | R / Colab | `<!-- paste link when due -->` *Coming soon* |
| **12** | Quantitative Text Analysis (QTA) & Course Integration | R / Colab | `<!-- paste link when due -->` *Coming soon* |

---

## Folder Structure (Mirrored Course Layout)

| Folder / File | What it's for |
| :--- | :--- |
| `BUAD405.Rproj` | Project file — Posit.Cloud opens this automatically so relative paths work everywhere. |
| `00_setup.R` | Run once on Day 1 to install and verify all core R packages. |
| `data/` | Weekly datasets & codebooks provided by your TA. Read from here — don't edit raw data. |
| `scripts/` | Weekly blanked starter `.R` scripts we read and fill in together during lab. |
| `output/figures/` | Plots you export from your scripts (`tutorial01_histogram.png`, etc.). |
| `output/tables/` | Summary and regression tables you export (`tutorial02_models.csv`, etc.). |
| `submissions/tutorials/` | Your renamed, completed in-lab tutorial scripts pushed to your fork. |
| `submissions/assignments/` | Your renamed, final graded assignment scripts pushed to your fork. |
| `tutor/` | Socratic AI Tutor prompt & data dictionary. |
| `docs/` | Powers the live GitHub Pages interactive HTML hub and tutorial pages. |

---

<!-- TEMPORARY DOCTOR DEMO SECTION — DELETE THIS BLOCK + demo/ + docs/demo/ AFTER MEETING -->
> **Instructor Preview (Temporary Demo):** Before the semester starts, preview the interactive Linear Regression concept demo at **[docs/demo/linear-regression.html](https://naeemamr.github.io/BUAD405-Applied-Econometrics/demo/linear-regression.html)** and its companion R files in [`demo/`](demo/). *(This temporary demo section and folder will be removed once semester tutorials launch.)*
