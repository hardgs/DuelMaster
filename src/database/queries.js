import { getDbInstance, markDirty } from './init.js';
import { normalizeName } from './name-normalize.js';

// Helper to convert sql.js result to array of objects
function resultToArray(result) {
  if (!result || result.length === 0) return [];
  const cols = result[0].columns;
  return result[0].values.map(row => {
    const obj = {};
    cols.forEach((col, i) => { obj[col] = row[i]; });
    return obj;
  });
}

function resultToObject(result) {
  const arr = resultToArray(result);
  return arr[0] || null;
}

export function runQuery(sql, params = []) {
  const db = getDbInstance();
  if (!db) throw new Error('Database not initialized');
  
  const stmt = db.prepare(sql);
  stmt.bind(params);
  const results = [];
  while (stmt.step()) {
    results.push(stmt.getAsObject());
  }
  stmt.free();
  return results;
}

export function runQueryOne(sql, params = []) {
  const results = runQuery(sql, params);
  return results[0] || null;
}

export function runExec(sql, params = []) {
  const db = getDbInstance();
  if (!db) throw new Error('Database not initialized');
  
  const stmt = db.prepare(sql);
  stmt.bind(params);
  stmt.step();
  const changes = db.getRowsModified();
  stmt.free();
  markDirty();
  return { changes };
}

// ============================================
// USER QUERIES
// ============================================

export async function createUser(username, email, passwordHash) {
  const result = runExec(
    'INSERT INTO users (username, email, password_hash) VALUES (?, ?, ?)',
    [username, email, passwordHash]
  );
  const user = runQueryOne('SELECT last_insert_rowid() as id');
  return { lastID: user?.id || 0, changes: result.changes };
}

export async function addXp(id, xp) {
  return runExec('UPDATE users SET xp = xp + ? WHERE id = ?', [xp, id]);
}

export async function getXp(id) {
  return (await runQueryOne('SELECT xp FROM users WHERE id = ?', [id]))?.xp || 0;
}

export async function getUserById(id) {
  return runQueryOne('SELECT id, username, email, avatar_url, coins, created_at, last_login FROM users WHERE id = ?', [id]);
}

export async function claimDailyReward(id, day, amount) {
  const r = runExec(
    'UPDATE users SET coins = coins + ?, last_daily_claim = ? WHERE id = ? AND (last_daily_claim IS NULL OR last_daily_claim < ?)',
    [amount, day, id, day]
  );
  if (r.changes === 0) return null;
  return runQueryOne('SELECT coins FROM users WHERE id = ?', [id]);
}

export async function addCoins(id, amount) {
  return runExec('UPDATE users SET coins = MAX(0, coins + ?) WHERE id = ?', [amount, id]);
}

export async function getUserByUsername(username) {
  return runQueryOne('SELECT id, username, email, avatar_url, coins, created_at, last_login, is_banned FROM users WHERE username = ? COLLATE NOCASE', [username]);
}

export async function getUserByEmail(email) {
  return runQueryOne('SELECT id, username, email, avatar_url, coins, created_at, last_login, is_banned FROM users WHERE email = ? COLLATE NOCASE', [email]);
}

// Login lookup: username OR email, case-insensitive. Only place (besides changePassword) that reads password_hash.
export async function getUserForLogin(identifier) {
  return runQueryOne(
    'SELECT id, username, password_hash, is_banned, ban_reason FROM users WHERE username = ? COLLATE NOCASE OR email = ? COLLATE NOCASE LIMIT 1',
    [identifier, identifier]
  );
}

export async function getUserAuthById(id) {
  return runQueryOne('SELECT id, username, is_banned FROM users WHERE id = ?', [id]);
}

export async function getUserPasswordHash(id) {
  return runQueryOne('SELECT password_hash FROM users WHERE id = ?', [id]);
}

// What other players may see about a user (no email / coins / login timestamps)
export async function getPublicUserById(id) {
  return runQueryOne('SELECT id, username, avatar_url, created_at FROM users WHERE id = ?', [id]);
}

export async function updateUserLogin(id) {
  return runExec('UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = ?', [id]);
}

export async function updateUserCoins(id, amount) {
  return runExec('UPDATE users SET coins = coins + ? WHERE id = ?', [amount, id]);
}

export async function setUserCoins(id, coins) {
  return runExec('UPDATE users SET coins = ? WHERE id = ?', [coins, id]);
}

export async function updateUserAvatar(id, avatarUrl) {
  return runExec('UPDATE users SET avatar_url = ? WHERE id = ?', [avatarUrl, id]);
}

export async function getUserWithTitles(id) {
  const user = await getUserById(id);
  if (!user) return null;
  
  const titles = await getUserTitles(id);
  const equipped = titles.find(t => t.equipped) || null;
  
  return { ...user, titles, equipped_title: equipped };
}

export async function getUserStats(id) {
  const result = runQueryOne(`
    SELECT 
      COUNT(*) as total_duels,
      SUM(CASE WHEN winner_id = ? THEN 1 ELSE 0 END) as wins,
      SUM(CASE WHEN (winner_id IS NOT NULL AND winner_id != ?) OR winner_is_ai = 1 THEN 1 ELSE 0 END) as losses,
      SUM(CASE WHEN winner_id IS NULL AND winner_is_ai = 0 THEN 1 ELSE 0 END) as draws
    FROM duels
    WHERE (player1_id = ? OR player2_id = ?) AND ended_at IS NOT NULL
  `, [id, id, id, id]);
  
  return {
    total_duels: result?.total_duels || 0,
    wins: result?.wins || 0,
    losses: result?.losses || 0,
    draws: result?.draws || 0,
  };
}

// ============================================
// CARD QUERIES
// ============================================

export async function insertCard(card) {
  return runExec(`
    INSERT OR REPLACE INTO cards (
      id, name, type, human_readable_type, frame_type, desc, race, attribute,
      level, atk, def, archetype, card_sets,
      image_url, image_url_small, image_url_cropped,
      is_monster, is_spell, is_trap,
      is_normal, is_effect, is_ritual, is_fusion, is_synchro, is_xyz, is_link, is_pendulum,
      link_rating, link_markers, pendulum_scale, pendulum_effect
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `, 
    [card.id, card.name, card.type, card.human_readable_type, card.frame_type, card.desc, card.race, card.attribute,
    card.level, card.atk, card.def, card.archetype, card.card_sets,
    card.image_url, card.image_url_small, card.image_url_cropped,
    card.is_monster, card.is_spell, card.is_trap,
    card.is_normal, card.is_effect, card.is_ritual, card.is_fusion, card.is_synchro, card.is_xyz, card.is_link, card.is_pendulum,
    card.link_rating, card.link_markers, card.pendulum_scale, card.pendulum_effect]
  );
}

export async function getCardById(id) {
  const card = runQueryOne('SELECT * FROM cards WHERE id = ?', [id]);
  if (card) {
    if (card.card_sets) card.card_sets = JSON.parse(card.card_sets);
    if (card.link_markers) card.link_markers = JSON.parse(card.link_markers);
  }
  return card;
}

// Shared WHERE builder for searchCards / countSearchCards
function buildCardFilter(params) {
  const { q, type, attribute, race, minLevel, maxLevel, minAtk, maxAtk, minDef, maxDef, extraDeck } = params;
  const where = [];
  const args = [];

  const text = typeof q === 'string' ? q.trim().slice(0, 100) : '';
  if (text) {
    // escape LIKE wildcards so searching for "50%" or "_" behaves literally
    const like = (v) => `%${v.replace(/[\\%_]/g, (c) => '\\' + c)}%`;
    // Persian / Arabic input also searches the translated card names (table card_names)
    const lang = typeof params.lang === 'string' ? params.lang.trim().toLowerCase() : '';
    const translated = lang === 'fa' || lang === 'ar' ? [lang] :(/[\u0600-\u06FF]/.test(text) ? ['fa', 'ar'] : []);
    if (!translated.length) {
      where.push("name LIKE ? ESCAPE '\\'");
      args.push(like(text));
    } else {
      where.push(`(name LIKE ? ESCAPE '\\' OR id IN (SELECT card_id FROM card_names WHERE lang IN (${translated.map(() => '?').join(',')}) AND name_norm LIKE ? ESCAPE '\\'))`);
      args.push(like(text), ...translated, like(normalizeName(text)));
    }
  }
  if (type) {
    // UI sends the category ("Monster"); DB stores "Effect Monster", "Fusion Monster", ...
    if (type === 'Monster') where.push("type LIKE '%Monster%'");
    else { where.push('type = ?'); args.push(type); }
  }
  if (attribute) { where.push('attribute = ?'); args.push(attribute); }
  if (race) { where.push('race = ?'); args.push(race); }

  const num = (col, op, v) => {
    if (Number.isFinite(v)) { where.push(`${col} ${op} ?`); args.push(v); }
  };
  num('level', '>=', minLevel); num('level', '<=', maxLevel);
  num('atk', '>=', minAtk); num('atk', '<=', maxAtk);
  num('def', '>=', minDef); num('def', '<=', maxDef);

  if (extraDeck === true) where.push('(is_fusion = 1 OR is_synchro = 1 OR is_xyz = 1 OR is_link = 1)');
  if (extraDeck === false) where.push('(is_fusion = 0 AND is_synchro = 0 AND is_xyz = 0 AND is_link = 0)');

  return { sql: where.length ? 'WHERE ' + where.join(' AND ') : '', args };
}

export async function searchCards(params) {
  const { sql, args } = buildCardFilter(params);
  const limit = Math.max(1, Math.min(parseInt(params.limit, 10) || 50, 100));
  const offset = Math.max(0, parseInt(params.offset, 10) || 0);
  return runQuery(`SELECT * FROM cards ${sql} ORDER BY name, id LIMIT ? OFFSET ?`, [...args, limit, offset]);
}

export async function countSearchCards(params) {
  const { sql, args } = buildCardFilter(params);
  return runQueryOne(`SELECT COUNT(*) AS total FROM cards ${sql}`, args)?.total || 0;
}

// Real, playable cards only (the dataset also contains "???" placeholders, tokens and skill cards)
const PLAYABLE = "(is_monster = 1 OR is_spell = 1 OR is_trap = 1) AND name != '???' AND frame_type NOT IN ('token', 'skill')";

export async function getRandomCards(limit) {
  return runQuery(`SELECT * FROM cards WHERE ${PLAYABLE} ORDER BY RANDOM() LIMIT ?`, [limit]);
}

export async function getCardsByIds(ids) {
  if (!ids.length) return [];
  const placeholders = ids.map(() => '?').join(',');
  return runQuery(`SELECT * FROM cards WHERE id IN (${placeholders})`, ids);
}

// ============================================
// BANLIST QUERIES
// ============================================

export async function getBanlist() {
  return runQuery('SELECT card_id, status FROM banlist');
}

export async function getBanlistStatus(cardId) {
  const result = runQueryOne('SELECT status FROM banlist WHERE card_id = ?', [cardId]);
  return result?.status || 'unlimited';
}

export async function setBanlistStatus(cardId, status) {
  const validStatuses = ['forbidden', 'limited', 'semi-limited', 'unlimited'];
  if (!validStatuses.includes(status)) {
    throw new Error('Invalid banlist status');
  }
  
  if (status === 'unlimited') {
    return runExec('DELETE FROM banlist WHERE card_id = ?', [cardId]);
  }
  
  return runExec(
    `INSERT OR REPLACE INTO banlist (card_id, status, updated_at) VALUES (?, ?, CURRENT_TIMESTAMP)`,
    [cardId, status]
  );
}

export async function validateDeckAgainstBanlist(deckCards) {
  const errors = [];
  const warnings = [];
  
  for (const deckCard of deckCards) {
    const cardId = deckCard.card_id;
    const count = deckCard.count;
    const status = await getBanlistStatus(cardId);
    
    if (status === 'forbidden' && count > 0) {
      const card = await getCardById(cardId);
      errors.push(`${card?.name || `Card ${cardId}`} is Forbidden (0 copies allowed)`);
    } else if (status === 'limited' && count > 1) {
      const card = await getCardById(cardId);
      errors.push(`${card?.name || `Card ${cardId}`} is Limited (max 1 copy allowed, found ${count})`);
    } else if (status === 'semi-limited' && count > 2) {
      const card = await getCardById(cardId);
      errors.push(`${card?.name || `Card ${cardId}`} is Semi-Limited (max 2 copies allowed, found ${count})`);
    }
  }
  
  return { valid: errors.length === 0, errors, warnings };
}

export async function validateDeck(deckId, userId) {
  const deck = await getDeckById(deckId, userId);
  if (!deck) {
    return { valid: false, errors: ['Deck not found'], warnings: [] };
  }
  
  const cards = await getDeckCards(deckId);
  const mainCards = cards.filter(c => c.deck_section === 'main');
  const extraCards = cards.filter(c => c.deck_section === 'extra');
  const sideCards = cards.filter(c => c.deck_section === 'side');
  
  const errors = [];
  const warnings = [];
  
  // Check main deck size (40-60)
  const mainCount = mainCards.reduce((sum, c) => sum + c.count, 0);
  if (mainCount < 40) {
    errors.push(`Main Deck must have at least 40 cards (currently ${mainCount})`);
  } else if (mainCount > 60) {
    errors.push(`Main Deck cannot exceed 60 cards (currently ${mainCount})`);
  }
  
  // Check extra deck size (0-15)
  const extraCount = extraCards.reduce((sum, c) => sum + c.count, 0);
  if (extraCount > 15) {
    errors.push(`Extra Deck cannot exceed 15 cards (currently ${extraCount})`);
  }
  
  // Check side deck size (0-15)
  const sideCount = sideCards.reduce((sum, c) => sum + c.count, 0);
  if (sideCount > 15) {
    errors.push(`Side Deck cannot exceed 15 cards (currently ${sideCount})`);
  }
  
  // Check max 3 copies per card across all sections
  const allCards = [...mainCards, ...extraCards, ...sideCards];
  const cardCounts = new Map();
  
  for (const dc of allCards) {
    const current = cardCounts.get(dc.card_id) || 0;
    cardCounts.set(dc.card_id, current + dc.count);
  }
  
  for (const [cardId, count] of cardCounts) {
    if (count > 3) {
      const card = await getCardById(cardId);
      errors.push(`${card?.name || `Card ${cardId}`}: Maximum 3 copies allowed (found ${count})`);
    }
  }
  
  // Validate against banlist
  const banlistResult = await validateDeckAgainstBanlist(allCards);
  errors.push(...banlistResult.errors);
  warnings.push(...banlistResult.warnings);
  
  return { valid: errors.length === 0, errors, warnings };
}

export async function getUserCardCount(userId) {
  return runQuery('SELECT card_id, count FROM user_cards WHERE user_id = ?', [userId]);
}

export async function getUserCardInventory(userId) {
  return runQuery(`
    SELECT uc.card_id, uc.count, c.*
    FROM user_cards uc
    JOIN cards c ON uc.card_id = c.id
    WHERE uc.user_id = ?
    ORDER BY c.name
  `, [userId]);
}

export async function addUserCard(userId, cardId) {
  return runExec(`
    INSERT INTO user_cards (user_id, card_id, count)
    VALUES (?, ?, 1)
    ON CONFLICT(user_id, card_id) DO UPDATE SET count = count + 1
  `, [userId, cardId]);
}

export async function addUserCards(userId, cards) {
  for (const { cardId, count } of cards) {
    await runExec(`
      INSERT INTO user_cards (user_id, card_id, count)
      VALUES (?, ?, ?)
      ON CONFLICT(user_id, card_id) DO UPDATE SET count = count + excluded.count
    `, [userId, cardId, count]);
  }
}

export async function removeUserCard(userId, cardId) {
  await runExec('UPDATE user_cards SET count = count - 1 WHERE user_id = ? AND card_id = ? AND count > 0', [userId, cardId]);
  await runExec('DELETE FROM user_cards WHERE user_id = ? AND card_id = ? AND count <= 0', [userId, cardId]);
}

// ============================================
// DECK QUERIES
// ============================================

export async function createDeck(userId, name, description = '') {
  const result = runExec('INSERT INTO decks (user_id, name, description) VALUES (?, ?, ?)', [userId, name, description]);
  const deck = runQueryOne('SELECT last_insert_rowid() as id');
  return { lastID: deck?.id || 0, changes: result.changes };
}

export async function getUserDecks(userId) {
  return runQuery(`
    SELECT d.*, 
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'main') as main_count,
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'extra') as extra_count,
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'side') as side_count
    FROM decks d
    WHERE d.user_id = ?
    ORDER BY d.updated_at DESC
  `, [userId]);
}

export async function getDeckById(deckId, userId) {
  return runQueryOne('SELECT * FROM decks WHERE id = ? AND user_id = ?', [deckId, userId]);
}

export async function getDeckCards(deckId) {
  return runQuery(`
    SELECT dc.*, c.*
    FROM deck_cards dc
    JOIN cards c ON dc.card_id = c.id
    WHERE dc.deck_id = ?
    ORDER BY dc.deck_section, c.name
  `, [deckId]);
}

export async function updateDeck(deckId, userId, name, description) {
  return runExec('UPDATE decks SET name = ?, description = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ? AND user_id = ?', [name, description, deckId, userId]);
}

export async function deleteDeck(deckId, userId) {
  return runExec('DELETE FROM decks WHERE id = ? AND user_id = ?', [deckId, userId]);
}

// Atomically replace a deck's cards: either the whole new list is saved or nothing changes.
export async function replaceDeckCards(deckId, cards) {
  return transaction(async (tx) => {
    tx.run('DELETE FROM deck_cards WHERE deck_id = ?', [deckId]);
    for (const c of cards) {
      tx.run(
        `INSERT INTO deck_cards (deck_id, card_id, count, deck_section) VALUES (?, ?, ?, ?)
         ON CONFLICT(deck_id, card_id, deck_section) DO UPDATE SET count = count + excluded.count`,
        [deckId, c.card_id, c.count, c.deck_section]
      );
    }
    tx.run('UPDATE decks SET updated_at = CURRENT_TIMESTAMP WHERE id = ?', [deckId]);
  });
}

export async function clearDeckCards(deckId) {
  return runExec('DELETE FROM deck_cards WHERE deck_id = ?', [deckId]);
}

export async function insertDeckCard(deckId, cardId, count, deckSection) {
  return runExec('INSERT INTO deck_cards (deck_id, card_id, count, deck_section) VALUES (?, ?, ?, ?)', [deckId, cardId, count, deckSection]);
}

export async function setActiveDeck(deckId, userId) {
  return runExec('UPDATE decks SET is_active = CASE WHEN id = ? THEN 1 ELSE 0 END WHERE user_id = ?', [deckId, userId]);
}

export async function getActiveDeck(userId) {
  return runQueryOne(`
    SELECT d.*, 
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'main') as main_count,
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'extra') as extra_count,
      (SELECT COALESCE(SUM(count), 0) FROM deck_cards WHERE deck_id = d.id AND deck_section = 'side') as side_count
    FROM decks d
    WHERE d.user_id = ? AND d.is_active = 1
  `, [userId]);
}

// ============================================
// DUEL QUERIES
// ============================================

export async function createDuel(duelId, player1Id, player2Id, player1DeckId, player2DeckId, isRanked, isAi, aiDifficulty) {
  return runExec(`
    INSERT INTO duels (id, player1_id, player2_id, player1_deck_id, player2_deck_id, is_ranked, is_ai, ai_difficulty)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
  `, [duelId, player1Id, player2Id, player1DeckId, player2DeckId, isRanked ? 1 : 0, isAi ? 1 : 0, aiDifficulty]);
}

// winnerId must be a real user id or null. AI victories pass winnerIsAi = true (the AI is not a user row).
export async function endDuel(duelId, winnerId, player1FinalLp, player2FinalLp, turns, coinsAwarded, replayData, winnerIsAi = false) {
  return runExec(`
    UPDATE duels
    SET winner_id = ?, winner_is_ai = ?, player1_final_lp = ?, player2_final_lp = ?,
        turns = ?, coins_awarded = ?, ended_at = CURRENT_TIMESTAMP, replay_data = ?
    WHERE id = ?
  `, [winnerId, winnerIsAi ? 1 : 0, player1FinalLp, player2FinalLp, turns, coinsAwarded, replayData, duelId]);
}

export async function getDuelById(duelId) {
  return runQueryOne('SELECT * FROM duels WHERE id = ?', [duelId]);
}

function duelFilter(userId, { filter = 'all', vsUserId, q } = {}) {
  let where = 'WHERE (d.player1_id = ? OR d.player2_id = ?) AND d.ended_at IS NOT NULL';
  const args = [userId, userId];
  if (filter === 'won') {
    where += ' AND d.winner_id = ?';
    args.push(userId);
  } else if (filter === 'lost') {
    where += ' AND ((d.winner_id IS NOT NULL AND d.winner_id != ?) OR d.winner_is_ai = 1)';
    args.push(userId);
  } else if (filter === 'draw') {
    where += ' AND d.winner_id IS NULL AND d.winner_is_ai = 0';
  } else if (filter === 'vs_user' && vsUserId) {
    where += ' AND (d.player1_id = ? OR d.player2_id = ?)';
    args.push(vsUserId, vsUserId);
  }
  const text = String(q || '').trim().slice(0, 80);
  if (text) {
    const like = `%${text}%`;
    where += " AND (u1.username LIKE ? OR IFNULL(u2.username, 'AI') LIKE ?)";
    args.push(like, like);
  }
  return { where, args };
}

export async function getUserDuels(userId, limit = 20, offset = 0, opts = {}) {
  const { where, args } = duelFilter(userId, opts);
  return runQuery(`
    SELECT d.id, d.player1_id, d.player2_id, d.winner_id, d.winner_is_ai, d.is_ranked, d.is_ai, d.ai_difficulty,
      d.turns, d.player1_final_lp, d.player2_final_lp, d.coins_awarded, d.started_at, d.ended_at,
      u1.username as player1_name, u1.avatar_url as player1_avatar,
      u2.username as player2_name, u2.avatar_url as player2_avatar,
      w.username as winner_name
    FROM duels d
    JOIN users u1 ON d.player1_id = u1.id
    LEFT JOIN users u2 ON d.player2_id = u2.id
    LEFT JOIN users w ON d.winner_id = w.id
    ${where}
    ORDER BY d.started_at DESC
    LIMIT ? OFFSET ?
  `, [...args, Math.max(1, Math.min(limit, 100)), Math.max(0, offset)]);
}

export async function countUserDuels(userId, opts = {}) {
  const { where, args } = duelFilter(userId, opts);
  return runQueryOne(`
    SELECT COUNT(*) as total FROM duels d
    JOIN users u1 ON d.player1_id = u1.id
    LEFT JOIN users u2 ON d.player2_id = u2.id
    ${where}
  `, args)?.total || 0;
}

export async function addDuelLog(duelId, turn, phase, playerId, actionType, actionData) {
  return runExec(`
    INSERT INTO duel_logs (duel_id, turn, phase, player_id, action_type, action_data)
    VALUES (?, ?, ?, ?, ?, ?)
  `, [duelId, turn, phase, playerId, actionType, actionData]);
}

export async function getDuelLogs(duelId) {
  return runQuery('SELECT * FROM duel_logs WHERE duel_id = ? ORDER BY turn, id', [duelId]);
}

// ============================================
// TITLE QUERIES
// ============================================

export async function getAllTitles() {
  return runQuery('SELECT * FROM titles WHERE is_hidden = 0 ORDER BY rarity, name');
}

export async function getUserTitles(userId) {
  return runQuery(`
    SELECT t.*, ut.unlocked_at, ut.equipped
    FROM titles t
    JOIN user_titles ut ON t.id = ut.title_id
    WHERE ut.user_id = ?
    ORDER BY t.rarity, t.name
  `, [userId]);
}

export async function unlockTitle(userId, titleId) {
  return runExec('INSERT OR IGNORE INTO user_titles (user_id, title_id, equipped) VALUES (?, ?, 0)', [userId, titleId]);
}

export async function equipTitle(userId, titleId) {
  return runExec('UPDATE user_titles SET equipped = CASE WHEN title_id = ? THEN 1 ELSE 0 END WHERE user_id = ?', [titleId, userId]);
}

export async function getEquippedTitle(userId) {
  return runQueryOne(`
    SELECT t.* FROM titles t
    JOIN user_titles ut ON t.id = ut.title_id
    WHERE ut.user_id = ? AND ut.equipped = 1
  `, [userId]);
}

// ============================================
// SHOP QUERIES
// ============================================

export async function getShopItems() {
  return runQuery('SELECT * FROM shop_items ORDER BY sort_order, id');
}

export async function getShopItemById(id) {
  return runQueryOne('SELECT * FROM shop_items WHERE id = ?', [id]);
}

// ============================================
// FRIEND INVITE QUERIES
// ============================================

export async function createInvite(code, creatorId, maxUses, expiresAt) {
  return runExec('INSERT INTO friend_invites (code, creator_id, max_uses, expires_at) VALUES (?, ?, ?, ?)', [code, creatorId, maxUses, expiresAt]);
}

export async function getInviteByCode(code) {
  return runQueryOne(`
    SELECT fi.*, u.username as creator_name
    FROM friend_invites fi
    JOIN users u ON fi.creator_id = u.id
    WHERE fi.code = ? AND fi.is_active = 1
  `, [code.toUpperCase()]);
}

// Atomically consumes one use. Returns true if the invite was valid (active, unexpired, uses left).
export async function useInvite(code) {
  const r = runExec(
    `UPDATE friend_invites SET uses = uses + 1,
       is_active = CASE WHEN uses + 1 >= max_uses THEN 0 ELSE 1 END
     WHERE code = ? AND is_active = 1 AND uses < max_uses AND (expires_at IS NULL OR expires_at > ?)`,
    [code, new Date().toISOString()]
  );
  return r.changes > 0;
}

export async function deactivateInvite(code) {
  return runExec('UPDATE friend_invites SET is_active = 0 WHERE code = ?', [code]);
}

export async function getUserInvites(userId) {
  return runQuery('SELECT * FROM friend_invites WHERE creator_id = ? ORDER BY created_at DESC', [userId]);
}

// ============================================
// SESSION QUERIES
// ============================================

export async function createSession(id, userId, refreshTokenHash, expiresAt) {
  return runExec('INSERT INTO sessions (id, user_id, refresh_token_hash, expires_at) VALUES (?, ?, ?, ?)', [id, userId, refreshTokenHash, expiresAt]);
}

// expires_at is stored as epoch milliseconds (string-compared ISO dates vs datetime('now') were unreliable)
export async function getSession(id) {
  return runQueryOne('SELECT * FROM sessions WHERE id = ? AND expires_at > ?', [id, Date.now()]);
}

export async function deleteSession(id) {
  return runExec('DELETE FROM sessions WHERE id = ?', [id]);
}

export async function deleteUserSessions(userId) {
  return runExec('DELETE FROM sessions WHERE user_id = ?', [userId]);
}

export async function cleanupExpiredSessions() {
  return runExec('DELETE FROM sessions WHERE expires_at <= ?', [Date.now()]);
}

// ============================================
// LEADERBOARD / STATS
// ============================================

export async function getLeaderboard() {
  return runQuery(`
    SELECT u.id, u.username, u.avatar_url,
      (SELECT COUNT(*) FROM duels d WHERE (d.player1_id = u.id OR d.player2_id = u.id) AND d.ended_at IS NOT NULL) AS total_duels,
      (SELECT COUNT(*) FROM duels d WHERE d.winner_id = u.id) AS wins,
      et.icon_url AS title_icon, et.name AS title_name
    FROM users u
    LEFT JOIN user_titles ut ON ut.user_id = u.id AND ut.equipped = 1
    LEFT JOIN titles et ON et.id = ut.title_id
    WHERE u.is_banned = 0 AND u.username NOT LIKE 'Guest\\_%' ESCAPE '\\'
    ORDER BY wins DESC, total_duels ASC, u.id ASC
    LIMIT 50
  `);
}

// ============================================
// TRANSACTION HELPERS
// ============================================

// sql.js has ONE connection. Without serialisation, two concurrent requests could issue
// BEGIN inside each other's transaction (error) or commit/rollback each other's work.
let txChain = Promise.resolve();

export function transaction(fn) {
  const run = async () => {
    const db = getDbInstance();
    if (!db) throw new Error('Database not initialized');

    db.run('BEGIN TRANSACTION;');
    try {
      const result = await fn({
        run: (sql, params) => runExec(sql, params),
        get: (sql, params) => runQueryOne(sql, params),
        all: (sql, params) => runQuery(sql, params),
      });
      db.run('COMMIT;');
      markDirty();
      return result;
    } catch (error) {
      try { db.run('ROLLBACK;'); } catch { /* nothing to roll back */ }
      throw error;
    }
  };
  const result = txChain.then(run, run);
  txChain = result.catch(() => {});
  return result;
}

// ============================================
// STARTER CONTENT / TITLES
// ============================================

// Gives a new account a playable collection and a legal starter deck (40 main-deck cards).
export async function giveStarterContent(tx, userId) {
  const pick = (where, n) => tx.all(
    `SELECT id FROM cards WHERE ${PLAYABLE} AND ${where} AND id NOT IN (SELECT card_id FROM banlist WHERE LOWER(status) = 'forbidden') ORDER BY RANDOM() LIMIT ?`, [n]
  );
  const monsters = pick("is_monster = 1 AND level <= 4 AND is_fusion = 0 AND is_synchro = 0 AND is_xyz = 0 AND is_link = 0", 22);
  const spells = pick("is_spell = 1", 10);
  const traps = pick("is_trap = 1", 8);
  const cards = [...monsters, ...spells, ...traps];
  if (cards.length === 0) return; // card database not imported yet

  for (const c of cards) {
    tx.run('INSERT INTO user_cards (user_id, card_id, count) VALUES (?, ?, 1) ON CONFLICT(user_id, card_id) DO UPDATE SET count = count + 1', [userId, c.id]);
  }
  tx.run("INSERT INTO decks (user_id, name, description, is_active) VALUES (?, 'Starter Deck', 'Auto-generated starter deck', 1)", [userId]);
  const deckId = tx.get('SELECT last_insert_rowid() AS id').id;
  for (const c of cards) {
    tx.run("INSERT INTO deck_cards (deck_id, card_id, count, deck_section) VALUES (?, ?, 1, 'main')", [deckId, c.id]);
  }
}

// Unlocks any titles whose condition the user now meets. Returns the newly unlocked titles.
export async function checkTitleUnlocks(userId) {
  const stats = await getUserStats(userId);
  const decks = runQueryOne('SELECT COUNT(*) AS n FROM decks WHERE user_id = ?', [userId])?.n || 0;
  const unique = runQueryOne('SELECT COUNT(*) AS n FROM user_cards WHERE user_id = ?', [userId])?.n || 0;
  const metrics = { duels: stats.total_duels, wins: stats.wins, decks, unique_cards: unique };

  const unlocked = [];
  for (const t of runQuery('SELECT * FROM titles')) {
    let cond;
    try { cond = JSON.parse(t.unlock_condition || 'null'); } catch { cond = null; }
    if (!cond || !(cond.type in metrics) || metrics[cond.type] < cond.value) continue;
    const r = runExec('INSERT OR IGNORE INTO user_titles (user_id, title_id, equipped) VALUES (?, ?, 0)', [userId, t.id]);
    if (r.changes > 0) unlocked.push(t);
  }
  return unlocked;
}
