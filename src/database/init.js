import initSqlJs from 'sql.js';
import { resolve } from 'path';
import { fileURLToPath } from 'url';
import { writeFileSync, renameSync, existsSync, mkdirSync, readFileSync } from 'fs';
import { dirname } from 'path';
import { config, PROJECT_ROOT } from '../config.js';
import { syncCardPool, syncBanlist, syncCardNames } from './import-cards.js';
import { ensureSocialSchema } from './social-schema.js';

const DB_PATH = config.database.path; // honours DB_PATH from .env (it was hard-coded before)
const DB_DIR = dirname(DB_PATH);
const SQL_WASM_PATH = resolve(PROJECT_ROOT, 'node_modules/sql.js/dist/sql-wasm.wasm');

let dbInstance = null;

export async function initializeDatabase() {
  // Ensure data directory exists
  if (!existsSync(DB_DIR)) {
    mkdirSync(DB_DIR, { recursive: true });
  }
  
  // Load SQL.js with WASM
  const SQL = await initSqlJs({
    locateFile: () => SQL_WASM_PATH,
  });
  
  // Load existing database or create new one
  let db;
  if (existsSync(DB_PATH)) {
    const fileBuffer = readFileSync(DB_PATH);
    db = new SQL.Database(fileBuffer);
  } else {
    db = new SQL.Database();
  }
  
  dbInstance = db;
  
  // Enable foreign keys (re-applied after every export(), which resets PRAGMAs in sql.js)
  db.run('PRAGMA foreign_keys = ON;');
  
  // ============================================
  // USERS TABLE
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS friends (
      user_id INTEGER NOT NULL,
      friend_id INTEGER NOT NULL,
      PRIMARY KEY (user_id, friend_id)
    );

    CREATE TABLE IF NOT EXISTS users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT UNIQUE NOT NULL,
      email TEXT UNIQUE,
      password_hash TEXT NOT NULL,
      avatar_url TEXT DEFAULT '/assets/avatars/default.png',
      coins INTEGER DEFAULT 1000,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      last_login DATETIME,
      is_banned BOOLEAN DEFAULT 0,
      ban_reason TEXT
    );
  `);
  
  // ============================================
  // CARDS TABLE (from YGOPRODeck)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS cards (
      id INTEGER PRIMARY KEY, -- YGOPRODeck ID
      name TEXT NOT NULL,
      type TEXT NOT NULL, -- Monster, Spell, Trap
      human_readable_type TEXT,
      frame_type TEXT, -- normal, effect, ritual, fusion, synchro, xyz, link, pendulum, spell, trap
      desc TEXT,
      race TEXT, -- Type/Monster type
      attribute TEXT, -- DARK, LIGHT, EARTH, WATER, FIRE, WIND, DIVINE
      level INTEGER DEFAULT 0,
      atk INTEGER,
      def INTEGER,
      archetype TEXT,
      card_sets TEXT, -- JSON array
      image_url TEXT,
      image_url_small TEXT,
      image_url_cropped TEXT,
      -- Monster specifics
      is_monster BOOLEAN DEFAULT 0,
      is_spell BOOLEAN DEFAULT 0,
      is_trap BOOLEAN DEFAULT 0,
      is_normal BOOLEAN DEFAULT 0,
      is_effect BOOLEAN DEFAULT 0,
      is_ritual BOOLEAN DEFAULT 0,
      is_fusion BOOLEAN DEFAULT 0,
      is_synchro BOOLEAN DEFAULT 0,
      is_xyz BOOLEAN DEFAULT 0,
      is_link BOOLEAN DEFAULT 0,
      is_pendulum BOOLEAN DEFAULT 0,
      link_rating INTEGER,
      link_markers TEXT, -- JSON array
      pendulum_scale INTEGER,
      pendulum_effect TEXT,
      is_tuner BOOLEAN DEFAULT 0, -- Synchro material (type line contains "Tuner")
      -- Search indexes
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );
  `);
  
  // Indexes for card search
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_name ON cards(name);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_type ON cards(type);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_race ON cards(race);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_attribute ON cards(attribute);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_level ON cards(level);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_archetype ON cards(archetype);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_cards_frame_type ON cards(frame_type);`);
  
  // ============================================
  // USER CARDS (Inventory)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS user_cards (
      user_id INTEGER NOT NULL,
      card_id INTEGER NOT NULL,
      count INTEGER DEFAULT 1,
      obtained_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (user_id, card_id),
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
    );
  `);
  
  // ============================================
  // DECKS
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS decks (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user_id INTEGER NOT NULL,
      name TEXT NOT NULL,
      description TEXT,
      is_active BOOLEAN DEFAULT 0,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
    );
  `);
  
  db.run(`
    CREATE TABLE IF NOT EXISTS deck_cards (
      deck_id INTEGER NOT NULL,
      card_id INTEGER NOT NULL,
      count INTEGER DEFAULT 1,
      deck_section TEXT NOT NULL CHECK (deck_section IN ('main', 'extra', 'side')),
      PRIMARY KEY (deck_id, card_id, deck_section),
      FOREIGN KEY (deck_id) REFERENCES decks(id) ON DELETE CASCADE,
      FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
    );
  `);
  
  // ============================================
  // DUELS & HISTORY
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS duels (
      id TEXT PRIMARY KEY, -- UUID
      player1_id INTEGER NOT NULL,
      player2_id INTEGER, -- NULL for AI duels
      player1_deck_id INTEGER,
      player2_deck_id INTEGER,
      winner_id INTEGER, -- NULL for draw
      is_ranked BOOLEAN DEFAULT 0,
      is_ai BOOLEAN DEFAULT 0,
      ai_difficulty TEXT,
      turns INTEGER DEFAULT 0,
      player1_final_lp INTEGER,
      player2_final_lp INTEGER,
      coins_awarded INTEGER DEFAULT 0,
      started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      ended_at DATETIME,
      replay_data TEXT, -- JSON
      FOREIGN KEY (player1_id) REFERENCES users(id),
      FOREIGN KEY (player2_id) REFERENCES users(id),
      FOREIGN KEY (player1_deck_id) REFERENCES decks(id),
      FOREIGN KEY (player2_deck_id) REFERENCES decks(id),
      FOREIGN KEY (winner_id) REFERENCES users(id)
    );
  `);
  
  // Migration: real daily reward (the client used to just add 100 coins locally, saving nothing)
  const userCols = db.exec('PRAGMA table_info(users)')[0]?.values.map((r) => r[1]) || [];
  if (!userCols.includes('last_daily_claim')) {
    db.run('ALTER TABLE users ADD COLUMN last_daily_claim TEXT;');
  }
  // Migration: AI isn't a user row, so "AI won" needs its own flag (winner_id stays NULL).
  const duelCols = db.exec('PRAGMA table_info(duels)')[0]?.values.map((r) => r[1]) || [];
  if (!duelCols.includes('winner_is_ai')) {
    db.run('ALTER TABLE duels ADD COLUMN winner_is_ai INTEGER DEFAULT 0;');
  }
  // Migration: player levels. Duels already played count towards XP.
  if (!userCols.includes('xp')) {
    db.run('ALTER TABLE users ADD COLUMN xp INTEGER DEFAULT 0;');
    db.run(`UPDATE users SET xp =
      100 * (SELECT COUNT(*) FROM duels WHERE winner_id = users.id) +
      30 * (SELECT COUNT(*) FROM duels WHERE (player1_id = users.id OR player2_id = users.id)
            AND (winner_is_ai = 1 OR winner_id <> users.id));`);
  }
  db.run(`CREATE INDEX IF NOT EXISTS idx_duels_player1 ON duels(player1_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_duels_player2 ON duels(player2_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_duels_date ON duels(started_at);`);
  
  // ============================================
  // DUEL LOGS (for replay)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS duel_logs (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      duel_id TEXT NOT NULL,
      turn INTEGER NOT NULL,
      phase TEXT NOT NULL,
      player_id INTEGER NOT NULL,
      action_type TEXT NOT NULL,
      action_data TEXT, -- JSON
      timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE CASCADE,
      FOREIGN KEY (player_id) REFERENCES users(id)
    );
  `);
  
  db.run(`CREATE INDEX IF NOT EXISTS idx_duel_logs_duel ON duel_logs(duel_id);`);
  
  // ============================================
  // TITLES / ACHIEVEMENTS
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS titles (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT UNIQUE NOT NULL,
      description TEXT NOT NULL,
      icon_url TEXT,
      rarity INTEGER DEFAULT 1, -- 1=common, 2=rare, 3=epic, 4=legendary
      unlock_condition TEXT, -- JSON: {type: 'wins', value: 10}
      is_hidden BOOLEAN DEFAULT 0,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );
  `);
  
  db.run(`
    CREATE TABLE IF NOT EXISTS user_titles (
      user_id INTEGER NOT NULL,
      title_id INTEGER NOT NULL,
      unlocked_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      equipped BOOLEAN DEFAULT 0,
      PRIMARY KEY (user_id, title_id),
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (title_id) REFERENCES titles(id) ON DELETE CASCADE
    );
  `);
  
  // ============================================
  // SHOP ITEMS
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS shop_items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      description TEXT,
      type TEXT NOT NULL CHECK (type IN ('card', 'pack', 'coins', 'title', 'avatar')),
      cost INTEGER NOT NULL,
      image_url TEXT,
      data TEXT, -- JSON: for packs {rewards: [...]}, for title {title_id}, etc.
      is_limited BOOLEAN DEFAULT 0,
      stock INTEGER DEFAULT -1, -- -1 = unlimited
      sort_order INTEGER DEFAULT 0,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );
  `);
  
  // ============================================
  // FRIEND INVITES
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS friend_invites (
      code TEXT PRIMARY KEY, -- Short code like "ABC123"
      creator_id INTEGER NOT NULL,
      max_uses INTEGER DEFAULT 1,
      uses INTEGER DEFAULT 0,
      expires_at DATETIME,
      is_active BOOLEAN DEFAULT 1,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (creator_id) REFERENCES users(id) ON DELETE CASCADE
    );
  `);
  
  db.run(`CREATE INDEX IF NOT EXISTS idx_invites_creator ON friend_invites(creator_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_invites_active ON friend_invites(is_active, expires_at);`);
  
  // ============================================
  // SESSIONS (for refresh tokens)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS sessions (
      id TEXT PRIMARY KEY,
      user_id INTEGER NOT NULL,
      refresh_token_hash TEXT NOT NULL,
      expires_at DATETIME NOT NULL,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
    );
  `);

  db.run(`CREATE INDEX IF NOT EXISTS idx_user_cards_user ON user_cards(user_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_decks_user ON decks(user_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_sessions_user ON sessions(user_id);`);
  
  db.run(`CREATE INDEX IF NOT EXISTS idx_sessions_user ON sessions(user_id);`);
  db.run(`CREATE INDEX IF NOT EXISTS idx_sessions_expires ON sessions(expires_at);`);
  
  // Social tables + one-time migration from the legacy directional friends table
  ensureSocialSchema(db);

  // First start: import the card database so starter decks / shop packs actually work
  syncCardPool(db, config.database.cardsJson);

  // ============================================
  // BANLIST (Forbidden/Limited/Semi-Limited cards)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS banlist (
      card_id INTEGER PRIMARY KEY,
      status TEXT NOT NULL CHECK (status IN ('forbidden', 'limited', 'semi-limited', 'unlimited')),
      updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
    );
  `);
  
  // Default banlist: the official TCG list that ships with the card data (Forbidden / Limited / Semi-Limited).
  // It replaces the former hand-typed list, which also had wrong ids (it forbade Blue-Eyes White Dragon).
  syncBanlist(db, config.database.cardsJson);

  // ============================================
  // TRANSLATED CARD NAMES (search in Persian / Arabic)
  // ============================================
  db.run(`
    CREATE TABLE IF NOT EXISTS card_names (
      card_id INTEGER NOT NULL,
      lang TEXT NOT NULL,
      name TEXT NOT NULL,
      name_norm TEXT NOT NULL,
      PRIMARY KEY (card_id, lang),
      FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
    );
  `);
  db.run('CREATE INDEX IF NOT EXISTS idx_card_names_name ON card_names(lang, name_norm);');
  syncCardNames(db, config.database.cardNamesJson);
  
  // ============================================
  // DEFAULT TITLES
  // ============================================
  const defaultTitles = [
    ['Duelist', 'Play your first duel', '/assets/titles/duelist.png', 1, JSON.stringify({type: 'duels', value: 1})],
    ['Rising Star', 'Win 10 duels', '/assets/titles/rising_star.png', 1, JSON.stringify({type: 'wins', value: 10})],
    ['Veteran', 'Win 50 duels', '/assets/titles/veteran.png', 2, JSON.stringify({type: 'wins', value: 50})],
    ['Master Duelist', 'Win 100 duels', '/assets/titles/master.png', 3, JSON.stringify({type: 'wins', value: 100})],
    ['King of Games', 'Win 500 duels', '/assets/titles/kog.png', 4, JSON.stringify({type: 'wins', value: 500})],
    ['Deck Builder', 'Create your first deck', '/assets/titles/builder.png', 1, JSON.stringify({type: 'decks', value: 1})],
    ['Collector', 'Own 100 unique cards', '/assets/titles/collector.png', 2, JSON.stringify({type: 'unique_cards', value: 100})],
    ['High Roller', 'Accumulate 100,000 coins', '/assets/titles/high_roller.png', 3, JSON.stringify({type: 'coins_earned', value: 100000})],
    ['Streak Master', 'Win 10 duels in a row', '/assets/titles/streak.png', 3, JSON.stringify({type: 'win_streak', value: 10})],
    ['Comeback King', 'Win from 100 LP or less', '/assets/titles/comeback.png', 2, JSON.stringify({type: 'comeback_win', value: 100})],
  ];
  
  for (const title of defaultTitles) {
    db.run(`INSERT OR IGNORE INTO titles (name, description, icon_url, rarity, unlock_condition) VALUES (?, ?, ?, ?, ?)`, title);
  }
  
  // ============================================
  // DEFAULT SHOP ITEMS
  // ============================================
  const defaultShop = [
    ['Starter Pack', '5 random cards', 'pack', 100, '/assets/packs/starter.png', JSON.stringify({
      rewards: [
        {card_id: 0, weight: 100, min_count: 5, max_count: 5}
      ], count: 5
    }), 1],
    ['Booster Pack', '10 cards with higher rare chance', 'pack', 500, '/assets/packs/booster.png', JSON.stringify({
      rewards: [
        {card_id: 0, weight: 100, min_count: 10, max_count: 10}
      ], count: 10
    }), 2],
    ['Mega Pack', '30 cards, guaranteed rare+', 'pack', 2000, '/assets/packs/mega.png', JSON.stringify({
      rewards: [
        {card_id: 0, weight: 100, min_count: 30, max_count: 30}
      ], count: 30
    }), 3],
  ];
  
  // shop_items has no UNIQUE(name), so seed only when empty (otherwise every restart duplicates the shop)
  if (!db.exec('SELECT 1 FROM shop_items LIMIT 1').length) {
    for (const item of defaultShop) {
      db.run(`INSERT INTO shop_items (name, description, type, cost, image_url, data, sort_order) VALUES (?, ?, ?, ?, ?, ?, ?)`, item);
    }
  }

  // Older databases only had packs. Add single-card offers and cosmetic titles once.
  if (!db.exec("SELECT 1 FROM shop_items WHERE type = 'card' LIMIT 1").length) {
    const singleCards = [
      ['Blue-Eyes White Dragon', 'Classic 3000 ATK Dragon', 300, 89631139],
      ['Dark Magician', 'The ultimate wizard in attack and defense', 300, 46986414],
      ['Red-Eyes Black Dragon', 'A fierce Dragon with huge attack power', 250, 74677422],
      ['Summoned Skull', 'A strong Level 6 Fiend', 200, 70781052],
      ['Monster Reborn', 'Special Summon a monster from either Graveyard', 200, 83764719],
      ['Polymerization', 'Fusion Summon using monsters from your hand or field', 150, 24094653],
    ];
    for (const [name, description, cost, cardId] of singleCards) {
      const card = db.exec(`SELECT id, name FROM cards WHERE id = ${Number(cardId)} LIMIT 1`);
      if (!card.length) continue;
      db.run(
        `INSERT INTO shop_items (name, description, type, cost, image_url, data, sort_order) VALUES (?, ?, 'card', ?, NULL, ?, 10)`,
        [name, description, cost, JSON.stringify({ card_id: Number(cardId) })]
      );
    }
  }
  if (!db.exec("SELECT 1 FROM shop_items WHERE type = 'title' LIMIT 1").length) {
    const cosmeticTitles = [
      ['Golden Duelist', 'A shining golden name for your profile.', '/assets/titles/kog.png', 4],
      ['Arcane Scholar', 'A purple name for students of the arcane.', '/assets/titles/veteran.png', 3],
    ];
    for (const [name, description, icon, rarity] of cosmeticTitles) {
      db.run(
        `INSERT OR IGNORE INTO titles (name, description, icon_url, rarity, unlock_condition) VALUES (?, ?, ?, ?, NULL)`,
        [name, description, icon, rarity]
      );
      const row = db.exec(`SELECT id FROM titles WHERE name = '${name.replace(/'/g, "''")}' LIMIT 1`);
      const titleId = row[0]?.values?.[0]?.[0];
      if (!titleId) continue;
      db.run(
        `INSERT INTO shop_items (name, description, type, cost, image_url, data, sort_order) VALUES (?, ?, 'title', ?, ?, ?, 20)`,
        [name, description, rarity >= 4 ? 5000 : 3000, icon, JSON.stringify({ title_id: titleId })]
      );
    }
  }
  
  // Save database to disk
  dirty = true;
  saveDatabase();
  
  console.log('Database initialized successfully at:', DB_PATH);
  return db;
}

// ---- Persistence ---------------------------------------------------------
// sql.js keeps the DB in memory; we flush it to disk when something changed.
let dirty = false;
let saveTimer = null;

export function markDirty() {
  dirty = true;
  if (!saveTimer) {
    saveTimer = setTimeout(() => {
      saveTimer = null;
      saveDatabase();
    }, 2000); // debounce bursts of writes
    saveTimer.unref?.();
  }
}

export function saveDatabase() {
  if (!dbInstance || !dirty) return;
  try {
    const data = dbInstance.export();
    // export() resets PRAGMAs in sql.js - without this FK constraints silently stop working
    dbInstance.run('PRAGMA foreign_keys = ON;');
    // write-then-rename so a crash mid-write can't corrupt the database file
    const tmp = DB_PATH + '.tmp';
    writeFileSync(tmp, Buffer.from(data));
    renameSync(tmp, DB_PATH);
    dirty = false;
  } catch (err) {
    console.error('Failed to save database:', err);
  }
}

export function getDbInstance() {
  return dbInstance;
}

export function getDatabase() {
  return dbInstance;
}