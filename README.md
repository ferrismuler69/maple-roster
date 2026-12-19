# Maple Roster

Four standalone Workers with map-specific reservations and owner settings. No personal information, real email, account tokens, or passwords are included. Each website uses the same D1 database, but records and settings are scoped to its fixed map ID. The four public URLs remain independent.

## Step 1 — GitHub
Extract the ZIP. Upload the **contents** (four map folders, schema.sql, README.md, and .gitignore) into the root of your repository. Commit the files to main. The repository can be public; keeping it private is also supported by Cloudflare Git integration. Enable GitHub email privacy before making commits.

## Step 2 — Cloudflare D1
Sign in to your free Cloudflare account. On the D1 SQL database page create a database called maple-roster. Open that database's Console, paste and run each statement in schema.sql (run separately if required). Copy the database ID displayed in the database overview. Database ID is a resource identifier, not an admin credential.
On GitHub, open each of the four map folders and edit wrangler.jsonc. Replace REPLACE_WITH_D1_DATABASE_ID with the same database ID in all four files. Commit each change. Do not add account credentials, API keys or owner password in GitHub.

## Step 3 — Deploy the four Workers
In Cloudflare Workers & Pages select Create application, then GitHub; authorize access to this repository as prompted. Import maple-roster. Create a Worker for each of the four folders, with the corresponding Worker name and root directory (important: name must match the name in the configuration):
- rotting-shaft-2
- perilous-descent-iii
- sleepy-dungeon-iii
- sleepy-dungeon-iiii
Use build command blank, deploy command npx wrangler deploy, and production branch main. If the dashboard starts with repository root, set the Root directory to the specific folder. Choose a neutral workers.dev account subdomain, not a personal name. Save and deploy each Worker. Check the given URLs, not an assumed domain.
Reference: https://developers.cloudflare.com/workers/ci-cd/builds/

## Step 4 — Owner-only settings
In each Worker open Settings > Variables and Secrets > Add. Set type Secret, name ADMIN_CODE, value a unique strong password of at least 16 characters. Use the same password for each if you prefer. Do NOT save the password in GitHub source; do not paste it into chat. Select Deploy. The public booking form does not require the owner code. The settings and cancellation actions are server-protected by the code. Only the booking browser or owner can cancel a booking. Cancellation tokens are stored in the booking browser, not shared.

## Step 5 — Test before sharing
Open each live Worker. Choose a future calendar date, click Book platform in the desired platform card, and select military-time start and stop times from the 30-minute dropdowns (e.g. 1200 to 1600). Earlier stop times mean the following day. Check that each platform shows the remaining available 30-minute time ranges and gaps between reservations. Toggle dark mode and refresh to verify the preference is saved. Create a booking for a future time, verify it appears when opened in a second browser, attempt to book the same platform and time (should fail), then cancel it in the original browser. Check that bookings on other map sites are independent. Enter the owner code to rename platforms. Open a private/incognito window to ensure no owner identity or secret is visible. Keep your hosting and GitHub profiles private and use neutral names. The software does not require real names or emails from players.

The project uses a free-tier database and Worker subject to Cloudflare usage limits. GitHub does not serve the database. The initial ChatGPT Sites remain separate and private; this is a fresh deployment and does not migrate existing live data.
