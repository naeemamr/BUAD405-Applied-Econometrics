# Your 24/7 BUAD 405 Socratic AI Tutor

Stuck on an RStudio error at 1 AM? Confused why `HC1` changed your p-value but not your slope?

Instead of pasting into generic ChatGPT (which guesses wrong column names and gives you code you can't explain in class), set up the **BUAD 405 Socratic Tutor** in 60 seconds. It's **100% free** and runs on your own Google or OpenAI account.

## How it works (and why it won't just hand you the answer)
- **Level 1 (1st ask):** Diagnoses what went wrong + asks 1 guiding question + gives 1 tiny hint.
- **Level 2 (2nd ask):** Gives a stronger hint + a `___` code skeleton.
- **Level 3+ (still stuck):** Shows a 1–3 line syntax example on a *different* dummy dataset so you can translate it yourself.
- Even if you beg it 5 times, it won't dump a full answer script—it breaks the step smaller so you actually get it.

## 60-Second Setup
- **Fastest way:** Open the **[1-Click Copy Setup Page](https://naeemamr.github.io/BUAD405-Applied-Econometrics/tutor.html)** (or grab the raw files right here: [`prompt.md`](prompt.md) + [`data_dictionary.md`](data_dictionary.md)).
- **Google Gemini (Free):** If your TA shared the official Gemini Skill link, just click **Add / Use**. Otherwise go to `gemini.google.com` → **Customize → Skills** (or **Gems**) → paste `prompt.md` + attach `data_dictionary.md`.
- **ChatGPT (Free):** Go to `chatgpt.com` → **New Project** → paste `prompt.md` into **Project Instructions** + upload `data_dictionary.md`.

## How to ask a great question
Paste this 3-liner whenever R throws red text at you:
```text
What I ran: [paste 2-3 lines]
Exact red error: [paste Console output]
My guess: [1 sentence on what you think broke]
```
