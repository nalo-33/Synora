# Personal Dashboard (GitHub Pages + Manager ACL)

## Files to upload to GitHub
- `index.html` — Main web app with Manager sign-in (`nalmh24.idris28@gmail.com`), read-only Viewer lock, Jeddah Prayer Times, and **Page Manager** for adding/deleting custom pages.
- `supabase_schema.sql` — Optional real backend RLS policy so only `nalmh24.idris28@gmail.com` can write/delete even outside the browser.
- `.nojekyll` — Prevents GitHub Pages from ignoring underscore assets.

## Deploy on GitHub Pages
1. Create a repository on GitHub.
2. Upload `index.html`, `supabase_schema.sql`, and `.nojekyll`.
3. Go to **Settings -> Pages**, choose `main` and `/ (root)`, then save.
