# Study League — real shared website setup

This version uses Supabase for real authentication and shared data. It is a static website, so you can deploy it on Netlify or Vercel without installing Node.js.

## What is real in this version
- Email/password account creation and login.
- Anonymous guest sign-in with a required display name.
- Shared participant list and live weekly leaderboard.
- Study stopwatch and manual entries saved to the shared database.
- Weekly report summary calculated from saved sessions.
- Row Level Security: signed-in league members can view league data; each user can create sessions only for their own account.

## 1. Create the database
1. Go to https://supabase.com/ and create a project.
2. In the project dashboard, open **SQL Editor** → **New query**.
3. Open `schema.sql` from this folder, copy all its contents into the SQL editor, and click **Run**.
4. Open **Authentication** → **Sign In / Providers** and enable **Anonymous Sign-Ins** for guest mode.
5. In **Project Settings** → **API** (or **Data API**), copy the Project URL and the publishable key (or legacy anon public key).

## 2. Add the project keys
1. In this folder, make a copy of `config.example.js`.
2. Rename the copy to `config.js`.
3. Put your Project URL in `url` and your publishable/anon key in `anonKey`.
4. Save the file. Do not share a service_role key or database password.

## 3. Test on your laptop
Open `index.html` using a local web server (recommended) rather than double-clicking it:
- Install Visual Studio Code if needed.
- Open this folder in VS Code.
- Install the **Live Server** extension.
- Right-click `index.html` → **Open with Live Server**.
The site should open at a localhost address. Create an account and then try guest mode in a private/incognito window to test a second participant.

## 4. Publish it
Easy option — Netlify:
1. Go to https://app.netlify.com/drop
2. Drag the whole `study-league-live` folder onto the page (make sure `config.js` is inside it).
3. Netlify gives you a public URL to share with friends.

You can also import the folder into a GitHub repository and deploy it through Vercel.

## Important notes before inviting friends
- Guest accounts are anonymous and tied to their browser/device. If browser data is cleared or they switch devices, they may lose access to that guest account. Encourage regular participants to create email/password accounts.
- Display names are unique across the league.
- The leaderboard is a friendly, self-reported competition. Manual entries cannot be independently verified.
- Weekly reports use the user's local calendar week (Monday through Sunday) in the dashboard. The weekly leaderboard queries the saved timestamps; for a group in one time zone, this is suitable. A production version should move week-boundary aggregation into a server-side function using the league's chosen time zone.
- Supabase free-tier limits and policies can change. Review the current Supabase dashboard before launch.
- Do not publish until you have run `schema.sql`, added your own Supabase URL/key, and tested sign-up, guest sign-in, and entries.
