// Normalised social schema + safe migration from the legacy `friends` table.
// Legacy rules: two opposite rows = accepted friendship; one row = pending request from user_id to friend_id.
export function ensureSocialSchema(db, log = console.log) {
  db.run(`
    CREATE TABLE IF NOT EXISTS schema_migrations (
      name TEXT PRIMARY KEY,
      applied_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );

    CREATE TABLE IF NOT EXISTS friend_requests (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      sender_id INTEGER NOT NULL,
      recipient_id INTEGER NOT NULL,
      status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'accepted', 'declined', 'cancelled')),
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL,
      responded_at TEXT,
      UNIQUE (sender_id, recipient_id),
      CHECK (sender_id != recipient_id),
      FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (recipient_id) REFERENCES users(id) ON DELETE CASCADE
    );

    CREATE TABLE IF NOT EXISTS friendships (
      user_low INTEGER NOT NULL,
      user_high INTEGER NOT NULL,
      created_at TEXT NOT NULL,
      PRIMARY KEY (user_low, user_high),
      CHECK (user_low < user_high),
      FOREIGN KEY (user_low) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (user_high) REFERENCES users(id) ON DELETE CASCADE
    );

    CREATE TABLE IF NOT EXISTS direct_messages (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      sender_id INTEGER NOT NULL,
      recipient_id INTEGER NOT NULL,
      body TEXT NOT NULL DEFAULT '',
      client_id TEXT,
      invite_room TEXT,
      invite_locked INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      read_at TEXT,
      CHECK (sender_id != recipient_id),
      FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (recipient_id) REFERENCES users(id) ON DELETE CASCADE
    );

    CREATE INDEX IF NOT EXISTS idx_friend_requests_recipient ON friend_requests(recipient_id, status);
    CREATE INDEX IF NOT EXISTS idx_friend_requests_sender ON friend_requests(sender_id, status);
    CREATE INDEX IF NOT EXISTS idx_direct_messages_pair ON direct_messages(sender_id, recipient_id, id);
    CREATE INDEX IF NOT EXISTS idx_direct_messages_recipient ON direct_messages(recipient_id, read_at);
    CREATE UNIQUE INDEX IF NOT EXISTS idx_direct_messages_client
      ON direct_messages(sender_id, client_id) WHERE client_id IS NOT NULL;
  `);

  if (db.exec("SELECT 1 FROM schema_migrations WHERE name = 'social_v1'").length) return;

  const legacy = db.exec("SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'friends'");
  const rows = legacy.length
    ? (db.exec('SELECT user_id, friend_id FROM friends WHERE user_id != friend_id')[0]?.values || [])
    : [];
  const users = new Set((db.exec('SELECT id FROM users')[0]?.values || []).map((r) => r[0]));
  const directed = new Set();
  for (const [a, b] of rows) {
    if (users.has(a) && users.has(b) && a !== b) directed.add(`${a}:${b}`);
  }
  const now = new Date().toISOString();
  let friendships = 0, requests = 0;

  db.run('BEGIN TRANSACTION;');
  try {
    const handled = new Set();
    for (const key of directed) {
      if (handled.has(key)) continue;
      const [a, b] = key.split(':').map(Number);
      const back = `${b}:${a}`;
      if (directed.has(back)) {
        handled.add(key); handled.add(back);
        const low = Math.min(a, b), high = Math.max(a, b);
        db.run('INSERT OR IGNORE INTO friendships (user_low, user_high, created_at) VALUES (?, ?, ?)', [low, high, now]);
        friendships++;
      } else {
        handled.add(key);
        const low = Math.min(a, b), high = Math.max(a, b);
        const friends = db.exec(`SELECT 1 FROM friendships WHERE user_low = ${low} AND user_high = ${high}`).length;
        if (friends) continue;
        db.run(
          `INSERT INTO friend_requests (sender_id, recipient_id, status, created_at, updated_at)
           VALUES (?, ?, 'pending', ?, ?)
           ON CONFLICT(sender_id, recipient_id) DO NOTHING`,
          [a, b, now, now]
        );
        requests++;
      }
    }
    db.run("INSERT OR IGNORE INTO schema_migrations (name) VALUES ('social_v1')");
    db.run('COMMIT;');
  } catch (err) {
    try { db.run('ROLLBACK;'); } catch { /* ignore */ }
    throw err;
  }
  if (friendships || requests) log(`[social] migrated ${friendships} friendships and ${requests} pending requests from legacy friends`);
}
