# English File Workbook – digital (Units 1A & 1B)

Static site: no build step, nothing to install.

## 1. Supabase
1. Create a project at supabase.com.
2. SQL Editor → paste `supabase.sql` → Run.
3. Project Settings → API → copy the **Project URL** and **anon/publishable key** into `config.js`.

## 2. GitHub → Vercel
1. Push this folder to a GitHub repo.
2. vercel.com → Add New → Project → import the repo.
3. Framework Preset: **Other**. Leave Build Command and Output Directory empty. Deploy.
4. Every `git push` redeploys automatically.

## 3. Collect scores
Supabase → Table Editor → `results` (one row per submission, with each answer in `answers`).
`best_scores` shows each student's best result per unit.

## Notes
- Answers are checked in the browser, so a determined student could tamper with a score. Fine for homework and practice; not for exams.
- Open-writing exercises (1A 2d, 1B 2e) are saved but not scored.
- Listening: tracks 1.1 and 1.2 are `1.1.mp3` and `1.2.mp3` in the main folder. For new tracks, add the mp3 and set `src:'X.mp3'` on the part in `index.html`.
- To add a unit: add an object to the `U` array in `index.html` and add its code to the `unit` check in `supabase.sql`.
