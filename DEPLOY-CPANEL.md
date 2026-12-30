# ============================================================
# HOW TO PUT DUEL MASTER ON cPanel (shared hosting) — step by step
# ============================================================
# Also works as a plain "Node.js web application" on any host
# (VPS, Plesk, Railway, a VPS with pm2, ...). The app is 100% JavaScript:
# the database is sql.js (WebAssembly SQLite — no native build steps),
# so it installs and runs on restricted shared hosting servers.

==========================================================
WHAT YOU NEED
==========================================================
- A cPanel account WITH the "Setup Node.js App" tool
  (Software → Setup Node.js App, provided by CloudLinux Node.js Selector).
  Ask your host to enable it if you don't see it — it is standard on most
  modern shared hosting.
- Node.js 20 or newer selectable in that tool (the app requires >= 20).
- The project zip (DuelMaster-...zip) on your computer.

==========================================================
STEP 0 — unzip and upload
==========================================================
1. Unzip the project on your computer.
2. In cPanel open **File Manager** and create a folder outside
   public_html if possible, e.g. `/home/USER/duelmaster`
   (inside public_html also works — see the .htaccess note in step 3).
3. Upload the zip there (Upload button) and use **Extract** in File Manager.

The important folders/files:
  public/        the browser app (what players download)
  src/           the Node.js server (Express + WebSocket)
  app.js         the Passenger startup file
  package.json   dependencies + postinstall build step
  .env.example   list of the environment variables
  data/          created automatically: yugioh.db (SQLite) lives here

==========================================================
STEP 1 — create the application in cPanel
==========================================================
1. cPanel → **Setup Node.js App** → **Create Application**.
2. Fill in:
   - Node.js version: the newest available (20+ required)
   - Application mode: **Production**
   - Application root: `duelmaster`          (the folder from step 0)
   - Application URL:  your domain, or a subdomain like `play.example.com`
     (you can also use a subfolder URL such as example.com/game)
   - Application startup file: **app.js**
3. Click **Create**.

==========================================================
STEP 2 — environment variables
==========================================================
Still in "Setup Node.js App", open the app and add these user-defined
environment variables:

| Name        | Value                                              |
|-------------|----------------------------------------------------|
| NODE_ENV    | production                                         |
| JWT_SECRET  | (see below — a long random string, REQUIRED)       |
| TRUST_PROXY | true                                               |
| DB_PATH     | ./data/yugioh.db                                   |

Generate a strong JWT_SECRET (run this on your computer, or use cPanel →
Terminal):

    node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"

PORT is provided automatically by cPanel/Passenger — do NOT set it.

==========================================================
STEP 3 — install dependencies and build
==========================================================
1. In "Setup Node.js App" click **Run NPM Install**.
   This runs `npm install` and then automatically the postinstall step
   (`node scripts/build-cards.js`) which compiles the 142 card effect
   scripts (lua/ → src/game/scripts/dist + public/js/cards.bundle.js).
2. (Only if that build step failed) open cPanel → **Terminal** and run:

        cd ~/duelmaster
        source /home/USER/nodevenv/duelmaster/20/bin/activate && cd /home/USER/duelmaster
        npm install
        npm run build:cards

   (The exact `source ...` line is shown at the top of your app's page in
   "Setup Node.js App" — copy it from there.)

3. Click **Start** (or **Restart**) in "Setup Node.js App".

Open your Application URL — the login page appears. Done.

==========================================================
STEP 4 — protect your files (only if the app folder is inside public_html)
==========================================================
The app already ships with a `.htaccess` that blocks web access to
`data/`, `src/`, `node_modules/`, `.env` etc. When Passenger serves the
app this is belt-and-braces, but keep it in place if you also allow
direct Apache access to that folder.

The SQLite database is created at `duelmaster/data/yugioh.db` on first
start (auto-imports the 500-card pool). Back that file up from time to
time — it contains the accounts, decks, coins and duels.

==========================================================
WEBSOCKETS (real-time duels)
==========================================================
Real-time duels use a WebSocket at `/ws`.
- cPanel's Node.js Selector (Passenger 5+) supports WebSockets — no
  extra configuration is needed on most hosts.
- If duels hang on "Waiting for duel data" while the login/deck pages
  work, your host's Apache may be stripping WebSocket upgrades:
  open a support ticket asking for "WebSocket support / mod_proxy with
  upgrade=websocket for Passenger Node.js apps".

==========================================================
PLAN B — plain Node.js web application (VPS / Plesk / any shell)
==========================================================
The same folder runs anywhere Node.js 20+ runs:

    cd duelmaster
    npm install          # also builds the card scripts (postinstall)
    NODE_ENV=production \
    JWT_SECRET=$(node -e "console.log(require('crypto').randomBytes(48).toString('hex'))") \
    TRUST_PROXY=true \
    PORT=3000 npm start  # listens on 0.0.0.0:3000

Behind nginx add:

    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

For a long-running service use pm2: `npm i -g pm2 && pm2 start app.js --name duelmaster && pm2 save`.

==========================================================
TROUBLESHOOTING
==========================================================
- **"JWT_SECRET must be set..."** → add the JWT_SECRET variable (step 2).
- **Page shows 503 / Passenger error** → open cPanel → Setup Node.js App
  → the log file shown there (usually `~/logs/...` or `stderr.log` in the
  app root) shows the real error.
- **"Module not found"** → the Node version selected is too old; pick 20+.
- **Cards missing / scripts error** → run `npm run build:cards` in Terminal.
- **Cannot write database** → `chmod -R 755 data` in File Manager.
- **Forgot password / users** → users are in the SQLite file `data/yugioh.db`
  (table `users`); use cPanel → Terminal + `sqlite3` or the app's own flows.

==========================================================
QUICK CHECKLIST
==========================================================
[ ] Upload zip + extract
[ ] Setup Node.js App: root=duelmaster, URL=..., startup file=app.js
[ ] NODE_ENV=production, JWT_SECRET=<random hex>, TRUST_PROXY=true
[ ] Run NPM Install (builds card scripts automatically)
[ ] Start / Restart
[ ] Open the URL → login screen → "Play as guest" works
