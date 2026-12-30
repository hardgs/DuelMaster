// Shared card importer used by `npm run import:cards` and by first-start auto-import.
import { readFileSync, existsSync } from 'fs';
import { normalizeName } from './name-normalize.js';

const INSERT_SQL = `
  INSERT OR REPLACE INTO cards (
    id, name, type, human_readable_type, frame_type, desc, race, attribute,
    level, atk, def, archetype, card_sets,
    image_url, image_url_small, image_url_cropped,
    is_monster, is_spell, is_trap,
    is_normal, is_effect, is_ritual, is_fusion, is_synchro, is_xyz, is_link, is_pendulum,
    link_rating, link_markers, pendulum_scale, pendulum_effect, is_tuner
  ) VALUES (${Array(32).fill('?').join(', ')})`;

// Some older rows carried literal quotes around the name (e.g. "\"A Case for K9\"").
export function cleanCardName(name) {
  let s = String(name ?? '').trim();
  while (s.length > 2 && ((s.startsWith('"') && s.endsWith('"')) || (s.startsWith("'") && s.endsWith("'")))) {
    s = s.slice(1, -1).trim();
  }
  return s;
}

export function mapCard(card) {
  const localArt = `/card-images/cards_cropped/${card.id}.jpg`;
  const type = card.type || '';
  const humanType = card.humanReadableCardType || '';
  const frameType = card.frameType || '';
  const has = (word) => humanType.includes(word) || frameType === word.toLowerCase();
  const typeline = Array.isArray(card.typeline) ? card.typeline : [];

  return [
    card.id, cleanCardName(card.name), type, humanType, frameType, card.desc || '', card.race || '', card.attribute || '',
    card.level || 0, card.atk ?? null, card.def ?? null, card.archetype || null,
    card.card_sets ? JSON.stringify(card.card_sets) : null,
    localArt, localArt, localArt,
    type.includes('Monster') ? 1 : 0, type === 'Spell Card' ? 1 : 0, type === 'Trap Card' ? 1 : 0,
    humanType.startsWith('Normal') ? 1 : 0,
    // "Effect Monster", "Flip Effect Monster", "Pendulum Effect Monster", ... all count as effect monsters
    humanType.includes('Effect') ? 1 : 0,
    humanType.includes('Ritual') ? 1 : 0,
    humanType.includes('Fusion') ? 1 : 0,
    humanType.includes('Synchro') ? 1 : 0,
    // the dataset spells it "XYZ Monster" in some places and "Xyz" in others
    /xyz/i.test(humanType) || frameType === 'xyz' ? 1 : 0,
    humanType.includes('Link') ? 1 : 0,
    has('Pendulum') ? 1 : 0,
    card.linkval || null,
    card.linkmarkers ? JSON.stringify(card.linkmarkers) : null,
    card.scale ?? null,
    card.pend_effect || card.pend_desc || null,
    typeline.includes('Tuner') ? 1 : 0,
  ];
}

export function cardsTableIsEmpty(db) {
  const res = db.exec('SELECT COUNT(*) FROM cards');
  return !res[0]?.values[0]?.[0];
}

/** Adds columns that were introduced after the table was first created (existing database files). */
export function migrateCardsTable(db, log = console.log) {
  const cols = db.exec('PRAGMA table_info(cards)')[0]?.values.map((r) => r[1]) || [];
  if (!cols.includes('is_tuner')) {
    db.run('ALTER TABLE cards ADD COLUMN is_tuner BOOLEAN DEFAULT 0;');
    db.run('UPDATE cards SET is_tuner = 1 WHERE human_readable_type LIKE "%Tuner%"');
    log('[pool] added cards.is_tuner');
  }
}

// Older databases stored remote card art links. Point them at the local copy in public/card-images.
export function migrateCardNames(db, log = console.log) {
  const res = db.exec("SELECT id, name FROM cards WHERE length(name) > 2 AND ((substr(name,1,1)='\"' AND substr(name,-1,1)='\"') OR (substr(name,1,1)='''' AND substr(name,-1,1)=''''))");
  const rows = res[0]?.values || [];
  const fix = rows.map(([id, name]) => [id, cleanCardName(name)]).filter(([id, name], i) => name && name !== rows[i][1]);
  if (!fix.length) return;
  db.run('BEGIN TRANSACTION;');
  try {
    const stmt = db.prepare('UPDATE cards SET name = ? WHERE id = ?');
    for (const [id, name] of fix) stmt.run([name, id]);
    stmt.free();
    db.run('COMMIT;');
  } catch (err) { db.run('ROLLBACK;'); throw err; }
  log(`[pool] cleaned ${fix.length} quoted card names`);
}

export function migrateCardImages(db, log = console.log) {
  const remote = '%images.ygoprodeck.com/images%';
  const row = db.exec('SELECT COUNT(*) FROM cards WHERE image_url LIKE ? OR image_url_small LIKE ? OR image_url_cropped LIKE ?', [remote, remote, remote]);
  const count = row[0]?.values[0]?.[0] || 0;
  if (!count) return;
  db.run(`UPDATE cards SET
    image_url = '/card-images/cards_cropped/' || id || '.jpg',
    image_url_small = '/card-images/cards_cropped/' || id || '.jpg',
    image_url_cropped = '/card-images/cards_cropped/' || id || '.jpg'`);
  log(`[images] switched ${count} card art links to the local copy`);
}

// Makes the cards table contain EXACTLY the card pool: imports missing cards and removes anything else
// (plus rows that referenced removed cards). Safe to run on every start.
export function syncCardPool(db, jsonPath, log = console.log) {
  migrateCardsTable(db, log);
  migrateCardImages(db, log);
  migrateCardNames(db, log);
  const have = new Set((db.exec('SELECT id FROM cards')[0]?.values || []).map((r) => r[0]));
  const cards = JSON.parse(readFileSync(jsonPath, 'utf8')).data || [];
  const want = new Set(cards.map((c) => c.id));
  const extra = [...have].filter((id) => !want.has(id));
  const missing = cards.filter((c) => !have.has(c.id));
  // the official TCG status of every pool card ("Forbidden" | "Limited" | "Semi-Limited", or none)
  const banned = cards.filter((c) => c.banlist_info?.ban_tcg).map((c) => [c.id, c.banlist_info.ban_tcg.toLowerCase()]);

  if (extra.length) {
    // chunks: SQLite limits the length of one statement
    db.run('BEGIN TRANSACTION;');
    try {
      for (let i = 0; i < extra.length; i += 500) {
        const list = extra.slice(i, i + 500).join(',');
        for (const table of ['deck_cards', 'user_cards', 'banlist']) db.run(`DELETE FROM ${table} WHERE card_id IN (${list})`);
        db.run(`DELETE FROM cards WHERE id IN (${list})`);
      }
      db.run('COMMIT;');
    } catch (err) { db.run('ROLLBACK;'); throw err; }
    log(`[pool] removed ${extra.length} cards outside the card pool`);
  }
  if (missing.length) {
    const stmt = db.prepare(INSERT_SQL);
    db.run('BEGIN TRANSACTION;');
    try { for (const c of missing) stmt.run(mapCard(c)); db.run('COMMIT;'); } catch (err) { db.run('ROLLBACK;'); throw err; } finally { stmt.free(); }
    log(`[pool] imported ${missing.length} pool cards`);
  }
  return want.size;
}

// Imports every card inside a single transaction (fast, and all-or-nothing).
export function importCards(db, jsonPath, log = console.log) {
  if (!existsSync(jsonPath)) {
    log(`[import] ${jsonPath} not found - skipping card import`);
    return 0;
  }
  migrateCardsTable(db, log);
  const cards = JSON.parse(readFileSync(jsonPath, 'utf8')).data || [];
  log(`[import] Importing ${cards.length} cards...`);

  const stmt = db.prepare(INSERT_SQL);
  db.run('BEGIN TRANSACTION;');
  try {
    for (const card of cards) {
      stmt.run(mapCard(card));
    }
    db.run('COMMIT;');
  } catch (err) {
    db.run('ROLLBACK;');
    throw err;
  } finally {
    stmt.free();
  }
  log('[import] Done.');
  return cards.length;
}

// The banlist table mirrors the official TCG list carried in the card data (no editor UI exists).
export function syncBanlist(db, jsonPath, log = console.log) {
  const cards = JSON.parse(readFileSync(jsonPath, 'utf8')).data || [];
  const rows = [];
  for (const c of cards) {
    const status = c.banlist_info?.ban_tcg?.toLowerCase();
    if (status && ['forbidden', 'limited', 'semi-limited'].includes(status)) rows.push([c.id, status]);
  }
  db.run('BEGIN TRANSACTION;');
  try {
    db.run('DELETE FROM banlist;');
    // every pool card is already in the cards table (syncCardPool runs first), so FK checks pass
    const stmt = db.prepare('INSERT OR REPLACE INTO banlist (card_id, status) VALUES (?, ?)');
    for (const r of rows) stmt.run(r);
    stmt.free();
    db.run('COMMIT;');
  } catch (err) { db.run('ROLLBACK;'); throw err; }
  log(`[banlist] ${rows.length} cards on the official TCG list`);
  return rows.length;
}

// Translated card names (Persian / Arabic) for the card search: { fa: { id: name }, ar: { id: name } },
// written by scripts/gen-cards-i18n.mjs. Re-synced only when the file changed (same number of rows = unchanged).
export function syncCardNames(db, jsonPath, log = console.log) {
  if (!existsSync(jsonPath)) return 0;
  const data = JSON.parse(readFileSync(jsonPath, 'utf8'));
  let count = 0;
  for (const m of Object.values(data)) for (const name of Object.values(m || {})) if (name) count++;
  const have = db.exec('SELECT COUNT(*) FROM card_names')[0]?.values[0][0] || 0;
  if (have === count) return count;
  db.run('BEGIN TRANSACTION;');
  try {
    db.run('DELETE FROM card_names;');
    // only names of cards that exist (the table has a foreign key on cards)
    const stmt = db.prepare('INSERT OR REPLACE INTO card_names (card_id, lang, name, name_norm) SELECT ?, ?, ?, ? WHERE EXISTS (SELECT 1 FROM cards WHERE id = ?)');
    for (const [lang, m] of Object.entries(data)) {
      for (const [id, name] of Object.entries(m || {})) {
        if (name) stmt.run([Number(id), lang, String(name), normalizeName(name), Number(id)]);
      }
    }
    stmt.free();
    db.run('COMMIT;');
  } catch (err) { db.run('ROLLBACK;'); throw err; }
  log(`[i18n] ${count} translated card names indexed for the search`);
  return count;
}
