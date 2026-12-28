# Warung Madura 24 Jam

![cover](docs/cover.webp)

**[Play in the browser](https://www.filemon-portofolio.my.id/games/warung-madura.html)** | **[itch.io](https://dragoanza.itch.io/warung-madura-24-jam)** | **[Download for Android](https://github.com/filemonmatthew-hub/warung-madura-24/raw/main/WarungMadura.apk)** (Android 7+)

A night-shift time-management game. Run a 24-hour Indonesian corner shop from 10 pm to dawn: grab orders, brew coffee, pump petrol, do the change in your head, and keep the tuyul out of the till. The UI is in Indonesian.

- 7 nights with a last guest on the final one, plus an endless overtime mode
- 15 customers to collect, 12 achievements and 7 shop upgrades
- Counterfeit notes, unpaid tabs, blackouts, a leaking roof and a thieving cat
- Online leaderboard for the endless mode: optional Google login, one locked nickname per account (Supabase). Everything else works offline
- One HTML file with inline SVG art and Web Audio sound, works offline

Open `index.html` to play. It fits phones in portrait or landscape, and laptops.

## Leaderboard and login
Playing needs no account. To appear on the online top 20 for the endless mode, players sign in with Google and pick one nickname. Nicknames are unique and locked, and only the best score per account is shown. The same account works in Last Sorter, Kang Parkir Legend, Warung Madura 24 Jam, Awas Ketipu!, Penjaga Kos Berhantu and Bengkel Kenangan.

- Sign-in happens in the browser at [filemon-portofolio.my.id/masuk](https://www.filemon-portofolio.my.id/masuk), so it also works from the Android app. The game never sees the Google session, only its own random key.
- Players can delete their account and scores on that page. What is stored: [privacy page](https://www.filemon-portofolio.my.id/privasi) (Indonesian).
- Built with Supabase Auth and Postgres. Schema and security rules are in `supabase/leaderboard.sql`; the key in the game is a publishable key.

## Android build
`KEYSTORE=/path/key.keystore KEYSTORE_PASS=... android/build.sh`

Built with AI assistance (Claude).
