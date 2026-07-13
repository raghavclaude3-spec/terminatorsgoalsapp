# Build Log — deploy guide

This is a single static HTML file (`index.html`). No build step, no framework — just push it and host it anywhere that serves static files.

## 1. Create the database (5 min, free)

1. Go to [supabase.com](https://supabase.com) → New Project.
2. Once it's ready, open **SQL Editor** → New query.
3. Paste the contents of `setup.sql` and click **Run**.
4. Go to **Settings → API**. Copy your **Project URL** and **anon public key**.

## 2. Connect the app to your database

Open `index.html` and find these two lines near the top of the `<script>` tag:

```js
const SUPABASE_URL = 'https://YOUR_PROJECT_REF.supabase.co';
const SUPABASE_ANON_KEY = 'YOUR_ANON_PUBLIC_KEY';
```

Replace them with the values from step 1. The anon key is meant to be public in client-side code like this — real access control comes from the Row Level Security policies in `setup.sql`.

## 3. Push to GitHub

```bash
cd build-log
git init
git add .
git commit -m "Initial commit"
gh repo create build-log --private --source=. --push
```

No `gh` CLI? Create an empty repo on github.com instead, then:
```bash
git remote add origin <the-url-github-gives-you>
git branch -M main
git push -u origin main
```

## 4. Deploy

Any static host works. Easiest options:

- **Vercel / Netlify**: New Project → Import your GitHub repo → deploy (no build settings needed, it's plain HTML).
- **GitHub Pages**: repo Settings → Pages → set source to your main branch.

You'll get a live URL within a minute or two. Every device that opens it will see the same roster, goals, calendar, and log — updates sync live across devices via Supabase's realtime feature.

## What changed from the artifact version

The original used Claude's `window.storage` API, which only works inside claude.ai. That's been replaced with a Supabase table (`board_data`) that stores the same key/value pairs your app already used (`goals`, `calendar-data`, `roster`, `progress-log`). Your own name/role selection still stays local to each browser (`localStorage`), same as before — it was always a per-device choice, not shared team data.

Everything else — all the UI, goal tracking, calendar, and progress log logic — is untouched.
