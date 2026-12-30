// Scaffold a Lua script for a card of the pool:   npm run script:new -- 55144522
import { readFileSync, writeFileSync, existsSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const id = Number(process.argv[2]);
if (!Number.isInteger(id)) { console.error('usage: npm run script:new -- <card id>'); process.exit(1); }
const card = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data.find((c) => c.id === id);
if (!card) { console.error(`Card ${id} is not in the card pool (src/game/card-pool.json). Add it there, then run: npm run pool:extract`); process.exit(1); }
const file = resolve(PROJECT_ROOT, `lua/cards/${id}.lua`);
if (existsSync(file)) { console.error(`${file} already exists`); process.exit(1); }

const text = String(card.desc).split('\n').map((l) => `-- ${l}`).join('\n');
const isMonster = card.type.includes('Monster');
const body = isMonster
  ? `  -- c:ignition{ range = {"monster"}, description = "...", condition = function(g) return true end, operation = function(g) end }
  -- c:trigger{ event = "flipped", range = {"monster"}, mandatory = true, condition = function(g) return g.event.card == g.card end, operation = function(g) end }
  -- c:continuous{ range = {"monster"}, stat = {atk = 0}, description = "..." }`
  : `  c:activate{
    description = "${String(card.desc).split('\n')[0].replace(/"/g, "'").slice(0, 100)}",
    condition = function(g) return true end,
    operation = function(g)
      -- TODO
    end,
  }`;
writeFileSync(file, `-- ${card.name} (${card.type}${card.race ? ', ' + card.race : ''})\n${text}\ncard(${id}, ${JSON.stringify(card.name)}, function(c)\n${body}\nend)\n`);
console.log(`Created lua/cards/${id}.lua - edit it, then run: npm run build:cards`);
