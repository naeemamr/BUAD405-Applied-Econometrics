# Linear Regression Demo — Does Higher GDP Mean Lower Youth Unemployment?

Before writing a single line of R, open the **[Interactive Linear Regression Visual Lab](https://naeemamr.github.io/BUAD405-Applied-Econometrics/demo/linear-regression.html)** and spend 3 minutes dragging dots around. Once you *see* what OLS, `HC1`, and `Cook's D` actually do, the R code takes half the time.

---

### What's Inside `demo/`

| File | What it's for |
| :--- | :--- |
| [`country_context_2020.csv`](country_context_2020.csv) | Real 2020 World Bank data for 16 countries — including **Egypt (`EGY`)**, Germany, Jordan, Nigeria, and South Africa. |
| [`starter.R`](starter.R) | Your working RStudio script. Fill in the `___` blanks, run chunk by chunk, and answer the short reflection prompts. |
| [`cheatsheet.md`](cheatsheet.md) | 1-page translation guide for R commands, level–log math, and the 5 mistakes that trip everyone up. |

---

### What You'll Actually Discover in This Demo

1. **Why we take `log(GDP)`:** Raw GDP per capita is super skewed (Nigeria `$7.7k` vs. USA `$67.4k`). Logging it makes relationships way cleaner — and turns slopes into **"for every +10% higher GDP..."** statements.
2. **The Omitted-Variable Plot Twist:** In the simple model, higher GDP barely looks linked to youth unemployment (`β̂₁ = -4.31`). Add `education_enrolment` and `internet_use`, and the slope jumps nearly **3×** to `-12.70`!
3. **Why `HC1` Robust SEs matter:** They leave your slopes **100% untouched** while fixing standard errors when spread isn't flat across countries.
4. **The South Africa Rule:** South Africa sits at **59.6%** youth unemployment (huge `Cook's D`). Do we delete it? **Nope.** We inspect it, test what happens with vs. without it, and tell the honest story.

---

### Stuck on a Blank or a Red Error?
Don't guess blindly — open your **[BUAD 405 Socratic AI Tutor](../tutor/README.md)**, paste your 2 lines + the exact Console error, and ask for a hint.
