# ScreenVault — online starter

A personal TV/movie tracker with Supabase Auth + Postgres sync and TMDB metadata/posters/seasons/episodes.

## Included
- Email/password signup and login through Supabase Auth.
- Per-user cloud library (plan / watching / watched) with Row Level Security.
- TMDB search, posters, metadata, cast, TV seasons and episode lists.
- Episode progress tracking.
- Personal spoiler/event notebook for identity reveals, powers, relationships, alliances and other secrets, tagged by season/episode.
- Import button to seed the user's confirmed watched list after login.

## Required external accounts (not included)
1. Supabase project: https://supabase.com/dashboard
2. TMDB developer account/API Read Access Token: https://www.themoviedb.org/settings/api
3. Vercel project to host the site and serverless TMDB proxy: https://vercel.com/

No credentials are embedded in this project. Do not send passwords, Supabase service-role keys, or TMDB tokens in public messages.

## Setup
### 1) Supabase database
- Create a Supabase project.
- Open SQL Editor.
- Run `supabase/schema.sql`.
- In Project Settings > API, copy the Project URL and the publishable key (or legacy anon key).
- In `index.html`, replace:
  - `YOUR_SUPABASE_PROJECT_URL`
  - `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY`
- Never use the `service_role` / secret key in the browser.

### 2) TMDB proxy secret
- Request a TMDB API Read Access Token in your TMDB account settings.
- Deploy this folder to Vercel.
- In Vercel Project Settings > Environment Variables, add:
  - Name: `TMDB_READ_ACCESS_TOKEN`
  - Value: your TMDB API Read Access Token
- Redeploy after adding the variable.
- The browser calls `/api/tmdb`; the TMDB token stays server-side.

### 3) Deploy
- Import the folder/repository into Vercel.
- Framework preset: Other.
- Build command: leave empty.
- Output directory: `.` (project root).
- Deploy. Open the deployment URL.

### 4) Create your account
- Open the deployed URL, choose “دخول / حساب جديد”, then “إنشاء حساب”.
- If email confirmation is enabled, confirm your email before logging in.
- Click “إضافة قائمتي المعروفة” to look up and import the watched titles previously confirmed in the conversation.
- The Last Kingdom is intentionally not seeded as completed; it was started but not continued.

## Important limitations of this starter
- This is a deployable starter, not a live hosted account. A Supabase project and TMDB token must be created by the owner before online sync works.
- TMDB provides catalogue metadata and artwork; it does not provide a verified episode-by-episode narrative of identity reveals, character knowledge, relationship turns, or spoiler timelines. Those story events are user-authored in the private notebook in this version. Do not treat generated summaries as canonical facts.
- TMDB data/images are subject to TMDB terms and attribution requirements. This project is non-commercial starter code; review TMDB terms before public/commercial launch.
- Account recovery/email delivery settings should be configured in Supabase before inviting other users.

## Attribution
This product uses the TMDB API but is not endorsed or certified by TMDB. See https://www.themoviedb.org/documentation/api/terms-of-use
