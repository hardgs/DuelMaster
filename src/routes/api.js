import express from 'express';
import crypto from 'crypto';
import { requireAuth } from '../auth/middleware.js';
import { config } from '../config.js';
import * as queries from '../database/queries.js';
import { setEmail } from '../auth/register.js';
import * as social from '../social/service.js';
import { getSocialRuntime } from '../social/runtime.js';

const router = express.Router();

// ---- helpers ---------------------------------------------------------------

const toInt = (v) => {
  const n = typeof v === 'string' && /^-?\d+$/.test(v) ? parseInt(v, 10) : v;
  return Number.isInteger(n) ? n : null;
};

const fail = (res, status, error) => res.status(status).json({ success: false, error });

// Wraps async handlers: logs the real error, returns a safe message (errors used to be swallowed silently)
const handler = (message, fn) => async (req, res) => {
  try {
    await fn(req, res);
  } catch (err) {
    if (err?.status) return fail(res, err.status, err.message);
    console.error(`[api] ${req.method} ${req.originalUrl}:`, err);
    fail(res, 500, message);
  }
};
const httpError = (status, message) => Object.assign(new Error(message), { status });

const isExtraDeckCard = (c) => !!(c.is_fusion || c.is_synchro || c.is_xyz || c.is_link);

// Validates + normalises a deck payload coming from the client. Throws 400 with a readable message.
async function normalizeDeckCards(userId, { main, extra, side }) {
  const sections = { main, extra, side };
  const rows = [];
  const ids = new Set();

  for (const [section, list] of Object.entries(sections)) {
    if (list === undefined) continue;
    if (!Array.isArray(list) || list.length > 200) throw httpError(400, `Invalid ${section} deck`);
    for (const entry of list) {
      const cardId = toInt(entry?.card_id);
      const count = entry?.count === undefined ? 1 : toInt(entry.count);
      if (cardId === null || count === null || count < 1 || count > 3) {
        throw httpError(400, `Invalid card entry in ${section} deck`);
      }
      rows.push({ card_id: cardId, count, deck_section: section });
      ids.add(cardId);
    }
  }

  // merge duplicates of the same card in the same section
  const merged = new Map();
  for (const r of rows) {
    const key = `${r.deck_section}:${r.card_id}`;
    merged.set(key, { ...r, count: (merged.get(key)?.count || 0) + r.count });
  }
  const finalRows = [...merged.values()];

  const cards = new Map((await queries.getCardsByIds([...ids])).map((c) => [c.id, c]));
  const used = new Map();

  for (const r of finalRows) {
    const card = cards.get(r.card_id);
    if (!card) throw httpError(400, `Unknown card ${r.card_id}`);
    if (r.deck_section === 'main' && isExtraDeckCard(card)) {
      throw httpError(400, `"${card.name}" belongs in the Extra Deck`);
    }
    if (r.deck_section === 'extra' && !isExtraDeckCard(card)) {
      throw httpError(400, `"${card.name}" cannot go in the Extra Deck`);
    }
    used.set(r.card_id, (used.get(r.card_id) || 0) + r.count);
  }
  // Deck building is free: the whole card pool is playable. Owned copies still exist as a collection
  // (inventory badges, "owned only" filter, shop) but no longer gate what a deck may contain.
  return finalRows;
}

// ============================================
// DECK ROUTES
// ============================================

router.get('/decks', requireAuth, handler('Failed to load decks', async (req, res) => {
  res.json({ success: true, decks: await queries.getUserDecks(req.user.id) });
}));

router.get('/decks/:id', requireAuth, handler('Failed to load deck', async (req, res) => {
  const deckId = toInt(req.params.id);
  const deck = deckId && (await queries.getDeckById(deckId, req.user.id));
  if (!deck) return fail(res, 404, 'Deck not found');

  const cards = await queries.getDeckCards(deckId);
  res.json({
    success: true,
    deck: {
      ...deck,
      main: cards.filter((c) => c.deck_section === 'main'),
      extra: cards.filter((c) => c.deck_section === 'extra'),
      side: cards.filter((c) => c.deck_section === 'side'),
    },
  });
}));

router.post('/decks', requireAuth, handler('Failed to create deck', async (req, res) => {
  const name = typeof req.body?.name === 'string' ? req.body.name.trim() : '';
  const description = typeof req.body?.description === 'string' ? req.body.description.trim().slice(0, 500) : '';
  if (!name) return fail(res, 400, 'Deck name required');
  if (name.length > 40) return fail(res, 400, 'Deck name must be 40 characters or fewer');
  if ((await queries.getUserDecks(req.user.id)).length >= 50) return fail(res, 400, 'Deck limit reached (50)');

  const result = await queries.createDeck(req.user.id, name, description);
  const deck = await queries.getDeckById(result.lastID, req.user.id);
  await queries.checkTitleUnlocks(req.user.id);
  res.status(201).json({ success: true, deck });
}));

router.put('/decks/:id', requireAuth, handler('Failed to update deck', async (req, res) => {
  const deckId = toInt(req.params.id);
  const deck = deckId && (await queries.getDeckById(deckId, req.user.id));
  if (!deck) return fail(res, 404, 'Deck not found');

  const { name, description } = req.body || {};
  const newName = typeof name === 'string' && name.trim() ? name.trim().slice(0, 40) : deck.name;
  // keep the old description when the client doesn't send one (it used to be wiped)
  const newDesc = typeof description === 'string' ? description.trim().slice(0, 500) : deck.description || '';

  // Validate everything BEFORE touching the database, then write atomically
  // the client sends mainDeck/extraDeck/sideDeck; main/extra/side is accepted as well
  const b = req.body || {};
  const sections = { main: b.mainDeck ?? b.main, extra: b.extraDeck ?? b.extra, side: b.sideDeck ?? b.side };
  const cards = await normalizeDeckCards(req.user.id, sections);
  await queries.updateDeck(deckId, req.user.id, newName, newDesc);
  if (Object.values(sections).some((v) => v !== undefined)) {
    await queries.replaceDeckCards(deckId, cards);
  }

  res.json({ success: true, deck: await queries.getDeckById(deckId, req.user.id) });
}));

router.delete('/decks/:id', requireAuth, handler('Failed to delete deck', async (req, res) => {
  const deckId = toInt(req.params.id);
  const result = deckId ? await queries.deleteDeck(deckId, req.user.id) : { changes: 0 };
  if (result.changes === 0) return fail(res, 404, 'Deck not found');
  res.json({ success: true });
}));

// There was a setActiveDeck query but no route that used it
router.post('/decks/:id/activate', requireAuth, handler('Failed to activate deck', async (req, res) => {
  const deckId = toInt(req.params.id);
  if (!deckId || !(await queries.getDeckById(deckId, req.user.id))) return fail(res, 404, 'Deck not found');
  await queries.setActiveDeck(deckId, req.user.id);
  res.json({ success: true });
}));

// Single validation implementation (banlist, 3-copy rule, sizes)
router.post('/decks/:id/validate', requireAuth, handler('Failed to validate deck', async (req, res) => {
  const deckId = toInt(req.params.id);
  if (!deckId) return fail(res, 404, 'Deck not found');
  const result = await queries.validateDeck(deckId, req.user.id);
  if (result.errors[0] === 'Deck not found') return fail(res, 404, 'Deck not found');

  const cards = await queries.getDeckCards(deckId);
  const total = (section) => cards.filter((c) => c.deck_section === section).reduce((n, c) => n + c.count, 0);
  res.json({
    success: true,
    valid: result.valid,
    errors: result.errors,
    warnings: result.warnings,
    counts: { main: total('main'), extra: total('extra'), side: total('side') },
  });
}));

// ============================================
// CARD ROUTES
// ============================================

const optInt = (v) => (v === undefined || v === '' ? undefined : toInt(String(v)) ?? undefined);

router.get('/cards/search', handler('Search failed', async (req, res) => {
  const { q = '', type, attribute, race, limit, offset } = req.query;
  const filter = {
    q: typeof q === 'string' ? q : '',
    type: typeof type === 'string' ? type : '',
    attribute: typeof attribute === 'string' ? attribute : '',
    race: typeof race === 'string' ? race : '',
    minLevel: optInt(req.query.minLevel), maxLevel: optInt(req.query.maxLevel),
    minAtk: optInt(req.query.minAtk), maxAtk: optInt(req.query.maxAtk),
    minDef: optInt(req.query.minDef), maxDef: optInt(req.query.maxDef),
    lang: typeof req.query.lang === 'string' ? req.query.lang : '', // fa / ar: also search the translated names
  };
  const [cards, total] = await Promise.all([
    queries.searchCards({ ...filter, limit: optInt(limit) ?? 50, offset: optInt(offset) ?? 0 }),
    queries.countSearchCards(filter),
  ]);
  res.json({ success: true, cards, total });
}));

// Must be registered BEFORE /cards/:id (kept explicit even though segment counts differ)
router.get('/cards/inventory/me', requireAuth, handler('Failed to load inventory', async (req, res) => {
  res.json({ success: true, inventory: await queries.getUserCardInventory(req.user.id) });
}));

router.get('/cards/:id', handler('Failed to load card', async (req, res) => {
  const id = toInt(req.params.id);
  const card = id && (await queries.getCardById(id)); // getCardById already parses the JSON columns
  if (!card) return fail(res, 404, 'Card not found');
  res.json({ success: true, card });
}));

// ============================================
// SHOP ROUTES
// ============================================

router.get('/shop', requireAuth, handler('Failed to load shop', async (req, res) => {
  const [items, inventory, user] = await Promise.all([
    queries.getShopItems(),
    queries.getUserCardInventory(req.user.id),
    queries.getUserById(req.user.id),
  ]);
  res.json({ success: true, items, inventory, coins: user.coins });
}));

router.post('/shop/buy', requireAuth, handler('Purchase failed', async (req, res) => {
  const itemId = toInt(req.body?.item_id);
  const quantity = req.body?.quantity === undefined ? 1 : toInt(req.body.quantity);
  // quantity must be validated: a negative quantity used to give coins instead of charging them
  if (itemId === null || quantity === null || quantity < 1 || quantity > 10) {
    return fail(res, 400, 'Invalid item or quantity (1-10)');
  }

  const receivedIds = [];
  let coins;

  // Balance/stock checks happen INSIDE the transaction so two simultaneous purchases can't both pass
  await queries.transaction(async (tx) => {
    const item = tx.get('SELECT * FROM shop_items WHERE id = ?', [itemId]);
    if (!item) throw httpError(404, 'Item not found');
    if (item.stock !== -1 && item.stock < quantity) throw httpError(400, 'Not enough stock');

    const total = item.cost * quantity;
    const spent = tx.run('UPDATE users SET coins = coins - ? WHERE id = ? AND coins >= ?', [total, req.user.id, total]);
    if (spent.changes === 0) throw httpError(400, 'Not enough coins');
    if (item.stock !== -1) tx.run('UPDATE shop_items SET stock = stock - ? WHERE id = ?', [quantity, itemId]);

    const data = JSON.parse(item.data || '{}');
    const give = (cardId) => {
      tx.run(
        `INSERT INTO user_cards (user_id, card_id, count) VALUES (?, ?, 1)
         ON CONFLICT(user_id, card_id) DO UPDATE SET count = count + 1`,
        [req.user.id, cardId]
      );
      receivedIds.push(cardId);
    };

    if (item.type === 'pack') {
      const perPack = data.count || data.rewards?.[0]?.min_count || 5;
      const pulled = tx.all(
        `SELECT id FROM cards
         WHERE (is_monster = 1 OR is_spell = 1 OR is_trap = 1) AND name != '???' AND frame_type NOT IN ('token', 'skill')
         ORDER BY RANDOM() LIMIT ?`,
        [perPack * quantity]
      );
      pulled.forEach((c) => give(c.id));
    } else if (item.type === 'card') {
      if (!data.card_id) throw httpError(500, 'Shop item is misconfigured');
      if (!tx.get('SELECT 1 AS x FROM cards WHERE id = ?', [data.card_id])) throw httpError(404, 'Card not found');
      for (let i = 0; i < quantity; i++) give(data.card_id);
    } else if (item.type === 'title') {
      const titleId = toInt(data.title_id);
      if (titleId === null) throw httpError(500, 'Shop item is misconfigured');
      if (!tx.get('SELECT 1 AS x FROM titles WHERE id = ?', [titleId])) throw httpError(404, 'Title not found');
      const owned = tx.get('SELECT 1 AS x FROM user_titles WHERE user_id = ? AND title_id = ?', [req.user.id, titleId]);
      if (owned) throw httpError(400, 'You already own this title');
      tx.run('INSERT INTO user_titles (user_id, title_id, equipped) VALUES (?, ?, 0)', [req.user.id, titleId]);
    } else {
      throw httpError(400, 'This item type cannot be purchased yet');
    }

    coins = tx.get('SELECT coins FROM users WHERE id = ?', [req.user.id]).coins;
  });

  const received = await queries.getCardsByIds([...new Set(receivedIds)]);
  const byId = new Map(received.map((c) => [c.id, c]));
  await queries.checkTitleUnlocks(req.user.id);

  res.json({
    success: true,
    message: 'Purchase successful',
    coins,
    // one entry per card pulled (duplicates included) so the pack opening shows every card
    received_cards: receivedIds.map((id) => byId.get(id)).filter(Boolean),
  });
}));

// One claim per UTC day, enforced atomically in the UPDATE
router.post('/shop/daily', requireAuth, handler('Failed to claim reward', async (req, res) => {
  const today = new Date().toISOString().slice(0, 10);
  const bonus = config.shop.dailyLoginBonus;
  const r = await queries.claimDailyReward(req.user.id, today, bonus);
  if (!r) return fail(res, 400, 'Daily reward already claimed. Come back tomorrow!');
  res.json({ success: true, coins: r.coins, amount: bonus });
}));

router.post('/shop/gift', requireAuth, handler('Gift failed', async (req, res) => {
  const recipientId = toInt(req.body?.recipient_id);
  const cardId = toInt(req.body?.card_id);
  if (recipientId === null || cardId === null) return fail(res, 400, 'Invalid recipient or card');
  if (recipientId === req.user.id) return fail(res, 400, 'Cannot gift to yourself');

  const recipient = await queries.getPublicUserById(recipientId);
  if (!recipient) return fail(res, 404, 'Recipient not found');

  await queries.transaction(async (tx) => {
    const took = tx.run('UPDATE user_cards SET count = count - 1 WHERE user_id = ? AND card_id = ? AND count > 0', [req.user.id, cardId]);
    if (took.changes === 0) throw httpError(400, "You don't own this card");
    tx.run('DELETE FROM user_cards WHERE user_id = ? AND card_id = ? AND count <= 0', [req.user.id, cardId]);
    tx.run(
      `INSERT INTO user_cards (user_id, card_id, count) VALUES (?, ?, 1)
       ON CONFLICT(user_id, card_id) DO UPDATE SET count = count + 1`,
      [recipientId, cardId]
    );
  });

  res.json({ success: true, message: `Gifted card to ${recipient.username}` });
}));

// ============================================
// PROFILE ROUTES
// ============================================

async function buildProfile(userId, isSelf) {
  const user = isSelf ? await queries.getUserById(userId) : await queries.getPublicUserById(userId);
  if (!user) return null;
  const titles = await queries.getUserTitles(userId);
  return {
    ...user,
    titles,
    equipped_title: titles.find((t) => t.equipped) || null,
    stats: await queries.getUserStats(userId),
  };
}

router.get('/profile/me', requireAuth, handler('Failed to load profile', async (req, res) => {
  res.json({ success: true, user: await buildProfile(req.user.id, true) });
}));

router.get('/profile/:id', handler('Failed to load profile', async (req, res) => {
  const id = toInt(req.params.id);
  const isSelf = !!req.user && req.user.id === id;
  const user = id && (await buildProfile(id, isSelf)); // other users no longer get email/coins/last_login
  if (!user) return fail(res, 404, 'User not found');
  res.json({ success: true, user, is_self: isSelf });
}));

const AVATAR_RE = /^\/assets\/avatars\/[a-zA-Z0-9_-]+\.(png|jpg|jpeg|webp|svg)$/;

router.put('/profile/email', requireAuth, handler('Failed to save email', async (req, res) => {
  const result = await setEmail(req.user.id, req.body?.email, req.body?.password);
  res.status(result.success ? 200 : 400).json(result);
}));

router.put('/profile/avatar', requireAuth, handler('Failed to update avatar', async (req, res) => {
  const avatarUrl = req.body?.avatar_url;
  if (typeof avatarUrl !== 'string' || !AVATAR_RE.test(avatarUrl)) {
    return fail(res, 400, 'Invalid avatar');
  }
  await queries.updateUserAvatar(req.user.id, avatarUrl);
  res.json({ success: true, avatar_url: avatarUrl });
}));

// ============================================
// TITLE ROUTES
// ============================================

router.get('/titles', requireAuth, handler('Failed to load titles', async (req, res) => {
  const owned = await queries.getUserTitles(req.user.id);
  res.json({
    success: true,
    all_titles: await queries.getAllTitles(),
    owned_titles: owned,
    equipped: owned.find((t) => t.equipped) || null,
  });
}));

router.post('/titles/equip', requireAuth, handler('Failed to equip title', async (req, res) => {
  const titleId = toInt(req.body?.title_id);
  const owned = await queries.getUserTitles(req.user.id);
  if (titleId === null || !owned.some((t) => t.id === titleId)) return fail(res, 400, "You don't own this title");
  await queries.equipTitle(req.user.id, titleId);
  res.json({ success: true });
}));

// ============================================
// DUEL HISTORY ROUTES
// ============================================

const historyView = (d, userId) => {
  const isP1 = d.player1_id === userId;
  const isAiOpponent = d.is_ai || d.player2_id == null;
  const opponentName = isAiOpponent ? 'AI' : (isP1 ? d.player2_name : d.player1_name) || 'Player';
  const opponentAvatar = isAiOpponent ? '/assets/avatars/default.png' : (isP1 ? d.player2_avatar : d.player1_avatar) || '/assets/avatars/default.png';
  const yourLp = isP1 ? d.player1_final_lp : d.player2_final_lp;
  const opponentLp = isP1 ? d.player2_final_lp : d.player1_final_lp;
  const won = d.winner_id != null ? d.winner_id === userId : d.winner_is_ai ? false : null;
  return {
    ...d,
    duel_id: d.id,
    opponent_name: opponentName,
    opponent_avatar: opponentAvatar,
    your_lp: Number(yourLp ?? 0),
    opponent_lp: Number(opponentLp ?? 0),
    coins_earned: d.is_ai ? (won ? d.coins_awarded || 0 : 0) : (d.coins_awarded || 0),
    won,
    ranked: !!d.is_ranked,
  };
};

router.get('/history', requireAuth, handler('Failed to load history', async (req, res) => {
  const limit = Math.max(1, Math.min(optInt(req.query.limit) ?? 20, 100));
  const offset = Math.max(0, optInt(req.query.offset) ?? 0);
  const filter = ['all', 'won', 'lost', 'draw', 'vs_user'].includes(req.query.filter) ? req.query.filter : 'all';
  const opts = { filter, vsUserId: optInt(req.query.vs_user_id), q: typeof req.query.q === 'string' ? req.query.q : '' };

  const [rows, total] = await Promise.all([
    queries.getUserDuels(req.user.id, limit, offset, opts),
    queries.countUserDuels(req.user.id, opts),
  ]);
  res.json({ success: true, duels: rows.map((d) => historyView(d, req.user.id)), total });
}));

router.get('/history/:duelId', requireAuth, handler('Failed to load replay', async (req, res) => {
  const duel = await queries.getDuelById(req.params.duelId);
  if (!duel || (duel.player1_id !== req.user.id && duel.player2_id !== req.user.id)) {
    return fail(res, 404, 'Duel not found');
  }
  const logs = await queries.getDuelLogs(req.params.duelId);
  let saved = null;
  try { saved = duel.replay_data ? JSON.parse(duel.replay_data) : null; } catch { saved = null; }

  const userId = req.user.id;
  const isP1 = duel.player1_id === userId;
  const meUser = await queries.getUserById(userId);
  const opponentId = isP1 ? duel.player2_id : duel.player1_id;
  const opponentUser = opponentId ? await queries.getPublicUserById(opponentId) : null;
  const isAiOpponent = duel.is_ai || duel.player2_id == null;

  const savedActions = Array.isArray(saved?.actions) ? saved.actions : [];
  const actions = savedActions.length
    ? savedActions
    : logs.map((row) => {
        let data = {};
        try { data = JSON.parse(row.action_data || '{}'); } catch { data = {}; }
        return {
          turn: row.turn,
          phase: Number(row.phase) || 0,
          player_name: data.player || '',
          action: row.action_type || '',
          details: data.details ?? '',
        };
      });

  const winnerId = duel.winner_is_ai ? 0 : (duel.winner_id ?? null);
  const replay = {
    duelId: duel.id,
    ranked: !!duel.is_ranked,
    winner: winnerId,
    turns: duel.turns || 0,
    player: {
      userId,
      username: meUser?.username || 'You',
      avatar_url: meUser?.avatar_url || '/assets/avatars/default.png',
      lp: Number(isP1 ? duel.player1_final_lp : duel.player2_final_lp) || 0,
    },
    opponent: {
      userId: opponentId || 0,
      username: isAiOpponent ? 'AI' : (opponentUser?.username || 'Player'),
      avatar_url: isAiOpponent ? '/assets/avatars/default.png' : (opponentUser?.avatar_url || '/assets/avatars/default.png'),
      lp: Number(isP1 ? duel.player2_final_lp : duel.player1_final_lp) || 0,
    },
    actions,
  };
  res.json({ success: true, replay, duel, logs });
}));

// ============================================
// FRIEND INVITE ROUTES
// ============================================

const INVITE_ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // no look-alike characters
const makeInviteCode = () =>
  Array.from(crypto.randomBytes(8), (b) => INVITE_ALPHABET[b % INVITE_ALPHABET.length]).join('');

router.post('/invites', requireAuth, handler('Failed to create invite', async (req, res) => {
  const maxUses = Math.min(Math.max(toInt(req.body?.max_uses ?? 1) ?? 1, 1), 100);
  const hours = Math.min(Math.max(Number(req.body?.expires_hours ?? 24) || 0, 0), 24 * 30);

  const code = makeInviteCode(); // crypto-random (Math.random was predictable); 32^8 space
  const expiresAt = hours > 0 ? new Date(Date.now() + hours * 3600 * 1000).toISOString() : null;
  await queries.createInvite(code, req.user.id, maxUses, expiresAt);

  res.json({
    success: true,
    invite_code: code,
    // the SPA routes on the hash, so /invite/CODE (what it returned before) never reached the invite handler
    invite_url: `${req.protocol}://${req.get('host')}/#invite/${code}`,
    expires_at: expiresAt,
  });
}));

router.get('/invites', requireAuth, handler('Failed to load invites', async (req, res) => {
  res.json({ success: true, invites: await queries.getUserInvites(req.user.id) });
}));

// Read-only lookup (consuming an invite happens when the guest joins via WebSocket)
router.post('/invites/accept', handler('Failed to accept invite', async (req, res) => {
  const code = typeof req.body?.invite_code === 'string' ? req.body.invite_code.trim().toUpperCase() : '';
  const invite = code && (await queries.getInviteByCode(code));
  if (!invite) return fail(res, 404, 'Invalid or expired invite code');
  if (invite.expires_at && new Date(invite.expires_at) < new Date()) return fail(res, 400, 'Invite has expired');
  if (invite.uses >= invite.max_uses) return fail(res, 400, 'Invite has reached maximum uses');

  res.json({
    success: true,
    invite: {
      code: invite.code,
      creator_id: invite.creator_id,
      creator_name: invite.creator_name,
      uses: invite.uses,
      max_uses: invite.max_uses,
      expires_at: invite.expires_at,
    },
  });
}));

// ============================================
// LEADERBOARD
// ============================================

router.get('/leaderboard', handler('Failed to load leaderboard', async (req, res) => {
  res.json({ success: true, leaders: await queries.getLeaderboard() });
}));

// ============================================
// SOCIAL: friends, requests, direct messages, room invites
// (same routes serve WebSocket RPC and HTTP fallback)
// ============================================

const notify = (userId, payload) => { try { getSocialRuntime().notify?.(userId, payload); } catch { /* offline */ } };
const refreshSocial = (...ids) => { for (const id of new Set(ids.filter(Boolean))) notify(id, { type: 'social', event: 'update' }); };

router.get('/social/state', requireAuth, handler('Failed to load social state', async (req, res) => {
  res.json({ success: true, ...(await social.getSocialState(req.user.id)) });
}));

router.get('/social/players', requireAuth, handler('Failed to search players', async (req, res) => {
  res.json({ success: true, players: await social.searchPlayers(req.user.id, req.query.q || '') });
}));

router.get('/social/friends', requireAuth, handler('Failed to load friends', async (req, res) => {
  res.json({ success: true, ...(await social.listFriends(req.user.id)) });
}));

router.post('/social/requests', requireAuth, handler('Failed to send friend request', async (req, res) => {
  const target = toInt(req.body?.user_id ?? req.body?.id);
  if (target === null) return fail(res, 400, 'Unknown player');
  const result = await social.sendFriendRequest(req.user.id, target);
  if (result.status === 'outgoing') notify(target, { type: 'social', event: 'friend_request', from: req.user.username });
  refreshSocial(req.user.id, target);
  res.json({ success: true, ...result });
}));

router.post('/social/requests/accept', requireAuth, handler('Failed to accept friend request', async (req, res) => {
  const ref = { requestId: toInt(req.body?.request_id), userId: toInt(req.body?.user_id) };
  const result = await social.acceptFriendRequest(req.user.id, ref);
  refreshSocial(req.user.id, result.userId);
  res.json({ success: true, ...result });
}));

router.post('/social/requests/decline', requireAuth, handler('Failed to decline friend request', async (req, res) => {
  const ref = { requestId: toInt(req.body?.request_id), userId: toInt(req.body?.user_id) };
  const result = await social.declineFriendRequest(req.user.id, ref);
  refreshSocial(req.user.id, result.userId);
  res.json({ success: true, ...result });
}));

router.post('/social/requests/cancel', requireAuth, handler('Failed to cancel friend request', async (req, res) => {
  const target = toInt(req.body?.user_id ?? req.body?.id);
  if (target === null) return fail(res, 400, 'Unknown player');
  const result = await social.cancelFriendRequest(req.user.id, target);
  refreshSocial(req.user.id, target);
  res.json({ success: true, ...result });
}));

router.delete('/social/friends/:id', requireAuth, handler('Failed to remove friend', async (req, res) => {
  const target = toInt(req.params.id);
  if (target === null) return fail(res, 400, 'Unknown player');
  const result = await social.removeFriend(req.user.id, target);
  refreshSocial(req.user.id, target);
  res.json({ success: true, ...result });
}));

router.get('/social/conversations', requireAuth, handler('Failed to load conversations', async (req, res) => {
  res.json({ success: true, ...(await social.listConversations(req.user.id)) });
}));

router.get('/social/messages/:id', requireAuth, handler('Failed to load messages', async (req, res) => {
  const peer = toInt(req.params.id);
  if (peer === null) return fail(res, 400, 'Invalid player');
  const result = await social.getMessages(req.user.id, peer, { limit: optInt(req.query.limit) ?? 50, beforeId: optInt(req.query.before) ?? null });
  res.json({ success: true, ...result });
}));

router.post('/social/messages', requireAuth, handler('Failed to send message', async (req, res) => {
  const target = toInt(req.body?.to ?? req.body?.user_id);
  if (target === null) return fail(res, 400, 'Invalid player');
  if (!social.checkSendRateLimit(req.user.id)) return fail(res, 429, 'You are sending messages too fast');
  const result = await social.sendMessage(req.user.id, target, {
    body: req.body?.body ?? req.body?.text,
    clientId: req.body?.client_id,
    invite: !!req.body?.invite,
  });
  if (result.duplicate) return res.json({ success: true, ...result });
  const envelope = { type: 'direct_message', message: result.message };
  notify(req.user.id, envelope);
  notify(target, envelope);
  res.json({ success: true, ...result });
}));

router.post('/social/messages/read', requireAuth, handler('Failed to mark messages read', async (req, res) => {
  const peer = toInt(req.body?.peer ?? req.body?.user_id);
  if (peer === null) return fail(res, 400, 'Invalid player');
  const result = await social.markRead(req.user.id, peer, toInt(req.body?.up_to_id));
  notify(req.user.id, { type: 'social', event: 'unread', peer, unread: result.unread });
  res.json({ success: true, ...result });
}));

// Unknown API routes -> JSON 404 (instead of falling through to the SPA)
router.use((req, res) => fail(res, 404, 'Not found'));

export { router as apiRouter };
