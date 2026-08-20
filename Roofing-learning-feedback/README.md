# Roofing Learning Hours — Anonymous Feedback

A single-page, fully anonymous feedback form for the weekly **Roofing Learning Hours (CX)**
session. Responses are stored in Supabase and exported from the Supabase dashboard.

## How it works

- `index.html` is a self-contained static page (no build step). Deploy it anywhere.
- On submit it `INSERT`s one row into the Supabase table `roofing_learning_feedback`
  using the project's **public** key.
- The public key can only insert — a Row-Level Security policy blocks reads — so no
  one using the page can see anyone's responses. It is anonymous by design: no name,
  email, login, or IP is collected.

## The questions → columns

| Column                     | Question                                   |
|----------------------------|--------------------------------------------|
| `session`                  | Which session the feedback is for          |
| `q1_will_join_again`       | Will you join Roofing Learning Hours again?|
| `q2_overall_value`         | Overall value (1–5)                        |
| `q3_relevance`             | Relevance to your work (1–5)               |
| `q4_clarity`               | Clarity of explanations/demo (1–5)         |
| `q5_too_technical`         | Was it too technical to follow? (Yes/No)   |
| `q5_too_technical_reason`  | Reason                                      |
| `q6_learned_applicable`    | Learned something applicable? (Yes/Somewhat/Not really) |
| `q7_most_useful`           | Most useful part                           |
| `q8_improvements`          | What would make sessions better            |
| `q9_topic_suggestions`     | Topics to cover next                        |
| `q10_anything_else`        | Anything else                              |

Plus `id` (uuid) and `submitted_at` (timestamp).

## Configuration

Supabase settings live at the bottom of `index.html`:

```js
const SUPABASE_URL = "https://sdbnmkbivozqdbtjahzd.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_...";   // public key, safe to expose
```

## Database setup

The table already exists on the Supabase project. To recreate it elsewhere, run
[`schema.sql`](./schema.sql) in the Supabase SQL editor.

## Exporting responses to Excel

1. Supabase Dashboard → **Table Editor** → `roofing_learning_feedback`
2. **Export → Export as CSV**
3. Open the CSV in Excel.

## Deploy

### GitHub
```bash
gh repo create Roofing-learning-feedback --public --source=. --remote=origin --push
# or, without the gh CLI:
# git remote add origin https://github.com/<you>/Roofing-learning-feedback.git
# git push -u origin main
```

### Vercel
- **Dashboard:** New Project → Import the GitHub repo → Deploy. No settings needed
  (static site, `index.html` served at root).
- **CLI:** `npm i -g vercel && vercel` then `vercel --prod`.

The Supabase URL and public key are baked into `index.html`, so there are no
environment variables to configure on Vercel.
