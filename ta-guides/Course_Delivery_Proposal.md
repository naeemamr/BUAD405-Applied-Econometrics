# BUAD 405 Applied Econometrics — Lab Delivery Proposal (Doctor & TA Team Sync)

> **Purpose:** Align the Course Instructor (Lectures) and the 4-TA Lab Team (~160–240 students, 20/section, 2–3 sections per TA) on a cohesive, zero-cost, AI-constructive practical curriculum before Week 1.

---

## 1. The Problem We Are Solving
- Students often enter Applied Econometrics intimidated by math, statistics, and R syntax—and already turn to general-purpose AI to copy-paste homework code without understanding what the output means.
- Static `.docx`/`.pdf` handouts and mixed software workflows make abstract ideas (log slopes, heteroskedasticity, omitted-variable bias, logistic cutoffs, PCA axes, stationarity) feel invisible.
- With **4 TAs teaching 8–12 lab sections**, students quickly notice inconsistency if tutorials aren't standardized.

## 2. What Stays Unchanged vs. What We Upgrade
- **Lectures, theoretical rigor, core datasets, and exams stay 100% under the Doctor's direction.**
- **Labs & Technical Delivery (Lead TA + 3 TAs) upgrade on 4 lightweight pillars:**

| Pillar | What It Is | Operational Cost & Risk |
| :--- | :--- | :--- |
| **1. One Unified Course Hub** | Single public GitHub repo + **GitHub Pages** website hosting starter R scripts, datasets, 1-page cheat sheets, interactive HTML labs, and Colab links (for 1–2 optional Python/QTA labs). | **\$0.** Runs in any uni lab PC browser; rolling week-by-week rollout. |
| **2. "See Theory" HTML Labs** | Interactive browser sandboxes (like our live Linear Regression demo) where students drag sliders (noise, sample size, heteroskedasticity, toggling South Africa in/out) *before* coding in RStudio. | **\$0, zero install.** 5–10 min visual hook at the start of every tutorial. |
| **3. Socratic "Tutor on Call"** | One centrally maintained **Google Gemini Skill** (shared as Viewer) + free ChatGPT copy-paste fallback. Grounded in our exact Data Dictionary; refuses to give graded answers, gives 1 hint at a time, and asks interpretation follow-ups. | **\$0 & zero TA quota drain** (runs on each student's own free Google/OpenAI account). |
| **4. Standardized TA Runbooks** | A 1-page minute-by-minute guide for every tutorial so all 4 TAs run the exact same live demo, catch the same top 3 errors, and close with the same 5-minute **"Rhyme Check"**. | **Saves TA prep time** and guarantees fairness across all 8–12 sections. |

## 3. How We Prevent Blind AI Copy-Pasting (Without Fragile Traps)
Instead of trying to ban AI (impossible) or hide secret watermarks (easily read/deleted), every tutorial requires:
1. **Course Style Signature:** Clean `tidyverse` + `|>` code with relative paths (`BUAD405.Rproj`) and a `#` comment on every line.
2. **Two Mandatory Verification Blocks:** `# --- SANITY CHECK ---` (verify one prediction or row count by hand) and `# --- WHAT THIS DOES NOT PROVE ---` (1–2 sentences on limitations).
3. **Live 5-Minute "Rhyme Check" in Tutorial:** Swap one variable live at the end of class (e.g., `life_expectancy` instead of `youth_unemployment`) and write a 2-sentence interpretation—effortless if they learned with the Tutor, obvious if they blind-copied.

## 4. Rolling Semester Roadmap (Built Just-in-Time with Lectures)
- **Before Week 1:** Test `00_setup.R` on 1 uni lab PC; hold 30-min sync with all 4 TAs; share Course Hub URL + Tutor link.
- **Core RStudio Arc:** Intro/Descriptive → Linear Regression *(live demo ready now!)* → Logistic Regression (Polish Bankruptcy) → Multivariate/PCA/Clustering/FA/SEM (Findex) → Time Series (EGX30) → Quantitative Text Analysis (QTA).
- **1–2 Python Labs (Optional):** Launched via one-click **Google Colab** badges directly from the Course Hub (zero local Python install on lab PCs).

## 5. Decisions Requested at This Meeting
1. Approve the **Course Hub + Interactive HTML Lab + Socratic AI Tutor** framework for lab sections.
2. Confirm the **final condensed week-by-week topic order** (including where QTA fits) so we stay 1–2 weeks ahead of lectures.
3. Confirm whether the **3-line Verification & Reflection block** can be included in assignment grading rubrics (e.g., 10–15% of each assignment grade).
