// Configuration for Yu-Gi-Oh Web App
// NOTE: dotenv must be loaded here (not in server.js). ES imports are hoisted,
// so loading it later in server.js meant .env was never applied to this file.
import 'dotenv/config';
import crypto from 'crypto';
import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
export const PROJECT_ROOT = resolve(__dirname, '..');

const isProd = process.env.NODE_ENV === 'production';

function int(value, fallback) {
  const n = parseInt(value, 10);
  return Number.isFinite(n) ? n : fallback;
}

let jwtSecret = process.env.JWT_SECRET;
const placeholder = !jwtSecret || jwtSecret.startsWith('your-super-secret') || jwtSecret.length < 32;
if (placeholder) {
  if (isProd) {
    throw new Error('JWT_SECRET must be set to a random string of at least 32 characters in production');
  }
  // Dev only: random per-process secret instead of a publicly known default.
  jwtSecret = crypto.randomBytes(48).toString('hex');
  console.warn('[config] JWT_SECRET not set (or too weak) - using a random dev secret. Access tokens reset on restart.');
}

const corsOrigins = (process.env.CORS_ORIGIN || '')
  .split(',')
  .map(s => s.trim())
  .filter(s => s && s !== '*');

export const config = {
  isProd,

  // Server
  port: int(process.env.PORT, 3000),
  host: process.env.HOST || '0.0.0.0',
  trustProxy: process.env.TRUST_PROXY || false,

  // JWT
  jwt: {
    secret: jwtSecret,
    accessTokenExpiry: '15m',
    refreshTokenExpiry: '30d',
  },

  // Database
  database: {
    path: resolve(PROJECT_ROOT, process.env.DB_PATH || './data/yugioh.db'),
    cardsJson: resolve(PROJECT_ROOT, 'src/game/card-data.json'), // only the card pool (src/game/card-pool.json)
    cardNamesJson: resolve(PROJECT_ROOT, 'src/game/card-names-i18n.json'), // translated names for the search (generated)
  },

  // WebSocket
  ws: {
    pingInterval: int(process.env.WS_PING_INTERVAL, 30000),
    maxPayload: 1024 * 1024, // 1MB is plenty for protobuf game messages
    maxMessagesPerSecond: 30,
  },

  // Game
  game: {
    startingLP: 8000,
    handSize: 5,
    turnTimeLimit: 90, // seconds
    maxMainDeck: 60,
    minMainDeck: 40,
    maxExtraDeck: 15,
    maxSideDeck: 15,
    drawPerTurn: 1,
  },

  // Shop / rewards
  shop: {
    dailyLoginBonus: 100,
    duelWinCoins: 50,
    duelLossCoins: 10,
    duelDrawCoins: 20,
    rankedWinBonus: 20,
  },

  // Card art: local copy inside public/card-images (no image API at runtime)
  images: {
    dir: resolve(PROJECT_ROOT, process.env.IMAGE_DIR || './public/card-images'),
  },

  // AI
  ai: {
    thinkTime: 800, // ms
    difficulties: {
      easy: { mistakeChance: 0.3, aggression: 0.3 },
      normal: { mistakeChance: 0.15, aggression: 0.5 },
      hard: { mistakeChance: 0.05, aggression: 0.7 },
      expert: { mistakeChance: 0.01, aggression: 0.85 },
    },
  },

  // Rate limiting
  rateLimit: {
    windowMs: 60000,
    maxRequests: 300, // general API budget per IP per minute
    authMaxRequests: 15, // login / register / guest per IP per minute
  },

  // CORS: the SPA is same-origin, so CORS is OFF unless origins are listed explicitly.
  cors: {
    origins: corsOrigins,
  },
};

export default config;
