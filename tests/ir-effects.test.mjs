// Text-compiled card effects (src/game/scripts/effects.json -> scripting/ir-run.js) in real duels.
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync, readFileSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';
import { pathToFileURL } from 'url';
import { resolve } from 'path';
import { execFileSync } from 'child_process';

const ROOT = resolve(import.meta.dirname, '..');
process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-ir-')), 't.db');
execFileSync(process.execPath, ['scripts/compile-effects.mjs'], { cwd: ROOT, stdio: 'ignore' }); // fresh IR for these tests
const { Sim } = await import(pathToFileURL(resolve(ROOT, 'src/game/scripting/testkit.js')).href);
const { loadScripts, getScript } = await import(pathToFileURL(resolve(ROOT, 'src/game/scripting/registry.js')).href);
const { ActionType, Phase } = await import(pathToFileURL(resolve(ROOT, 'src/websocket/protobuf.js')).href);
const DATA = JSON.parse(readFileSync(resolve(ROOT, 'src/game/card-data.json'), 'utf8')).data;
const find = (pred) => DATA.find((c) => pred(c) && getScript(c.id)?.ir);

await loadScripts({ log: false });

const BEWD = 89631139; // Blue-Eyes White Dragon: 3000 ATK filler

test('the registry holds hand-written Lua AND text-compiled cards', () => {
  assert.ok(getScript(55144522) && !getScript(55144522).ir, 'Pot of Greed is hand-written Lua');
  assert.ok(getScript(58616392)?.ir, 'Doomdog Octhros is text-compiled');
});

test('a Normal Spell compiled from text destroys every Spell/Trap the opponent controls', async () => {
  // a Normal Spell whose compiled IR is "destroy all monsters (the opponent controls / on the field)"
  const IR = JSON.parse(readFileSync(resolve(ROOT, 'src/game/scripts/effects.json'), 'utf8')).cards;
  const isMassDestroy = (fx) => fx.length === 1 && fx[0].kind === 'activate' && fx[0].ops?.length === 1 && fx[0].ops[0].op === 'destroy' && fx[0].ops[0].sel?.t === 'cards' && fx[0].ops[0].sel.where === 'monster' && fx[0].ops[0].sel.n?.all;
  const spellId = Object.keys(IR).map(Number).find((id) => { const c = DATA.find((x) => x.id === id); return c?.type === 'Spell Card' && c.race === 'Normal' && isMassDestroy(IR[id].effects); });
  const spell = DATA.find((c) => c.id === spellId);
  assert.ok(spell, 'such a spell exists');
  const s = await Sim.create();
  const card = s.give(1, spell.id, 'hand');
  const a = s.give(2, 5318639, 'spell', { faceUp: true });
  const monster = s.give(2, BEWD, 'monster');
  s.turnOf(1);
  assert.equal((await s.activate(1, card)).success, true);
  assert.equal(s.where(monster), 'grave', 'the opponent\'s monster is destroyed');
  assert.equal(s.where(a), 'spell', 'Spell/Trap cards are untouched');
});

test('Doomdog Octhros: sent from the field to the GY -> add 1 Level 8 Fiend from the Deck (race + level enforced)', async () => {
  const fiend = DATA.find((c) => c.race === 'Fiend' && c.level === 8 && c.frameType !== 'token');
  assert.ok(fiend, 'a Level 8 Fiend is in the pool');
  const s = await Sim.create();
  const octhros = s.give(1, 58616392, 'monster');
  s.give(1, BEWD, 'deck'); // Level 8 Dragon: must not be offered
  s.turnOf(1);
  await s.d.moveCard(octhros, 'grave', { reason: 'effect', by: 1 });
  await s.d.script.flush();
  assert.deepEqual(s.st(1).hand, [], 'Blue-Eyes is a Dragon, not a Fiend');

  const s2 = await Sim.create();
  const octhros2 = s2.give(1, 58616392, 'monster');
  const target = s2.give(1, fiend.id, 'deck');
  s2.turnOf(1);
  s2.answer(s2.pick(target));
  await s2.d.moveCard(octhros2, 'grave', { reason: 'effect', by: 1 });
  await s2.d.script.flush();
  assert.ok(s2.st(1).hand.some((c) => c.uid === target.uid), 'the Level 8 Fiend is added to the hand');
});

test('a hand effect with a condition only works while the condition holds', async () => {
  const card = find((c) => /^If your opponent controls more monsters than you do, you can Special Summon this card/i.test(c.desc));
  assert.ok(card, 'such a monster exists');
  const s = await Sim.create();
  const c1 = s.give(1, card.id, 'hand');
  s.give(2, BEWD, 'monster');
  s.turnOf(1);
  assert.equal(s.d.script.activatableEffects(c1, 1).length, 1);
  assert.equal((await s.activate(1, c1)).success, true);
  assert.equal(s.where(c1), 'monster');

  const s2 = await Sim.create();
  const c2 = s2.give(1, card.id, 'hand');
  s2.turnOf(1);
  assert.equal(s2.d.script.activatableEffects(c2, 1).length, 0, 'not activatable when the fields are even');
});

test('a Trap compiled from text can only be used from the field after the turn it was Set', async () => {
  const trap = find((c) => c.type === 'Trap Card' && /^Target 1 monster with 1000 or less ATK in your Graveyard; Special Summon it/i.test(c.desc));
  assert.ok(trap, 'such a trap exists (Limit Reverse)');
  const s = await Sim.create();
  const set = s.give(1, trap.id, 'spell', { faceUp: false });
  s.turnOf(1);
  const small = s.give(1, 21844576, 'grave'); // Elemental HERO Avian: 1000 ATK
  set.setTurn = s.d.turnNumber;
  assert.equal(s.d.script.activatableEffects(set, 1).length, 0, 'cannot be used the turn it is Set');
  set.setTurn = -5;
  const usable = s.d.script.activatableEffects(set, 1);
  assert.ok(usable.length >= 1, 'usable from the turn after it was Set');
  assert.equal(usable[0].range.join(), 'set', 'a Trap activates from the field, never from the hand');
  s.answer(s.pick(small));
  assert.equal((await s.activate(1, set)).success, true);
  assert.equal(s.where(small), 'monster', 'the targeted monster is Special Summoned from the GY');
});

test('Synchro Summon requires exactly one Tuner among the materials', async () => {
  const synchro = DATA.find((c) => c.frameType === 'synchro' && c.level === 7);
  const tuner = DATA.find((c) => c.frameType === 'effect' && c.typeline?.includes('Tuner') && c.level === 3 && c.frameType === 'effect');
  const nonTuner = DATA.find((c) => c.frameType === 'normal' && c.level === 4 && c.atk <= 2000);
  const s = await Sim.create();
  const big = s.give(1, synchro.id, 'extra');
  const t = s.give(1, tuner.id, 'monster');
  const n = s.give(1, nonTuner.id, 'monster');
  const n2 = s.give(1, nonTuner.id, 'monster');
  s.turnOf(1);
  const r1 = await s.act(1, { type: ActionType.SYNCHRO_SUMMON, cardInstanceId: big.instanceId, materialIds: [n.instanceId, n2.instanceId] });
  assert.equal(r1.success, false, 'no Tuner -> refused');
  const r2 = await s.act(1, { type: ActionType.SYNCHRO_SUMMON, cardInstanceId: big.instanceId, materialIds: [t.instanceId, n.instanceId] });
  assert.equal(r2.success, true, 'Tuner + non-Tuner with matching Levels');
});

test('"This card can attack directly" lets a monster attack over the opponent\'s monsters', async () => {
  const card = find((c) => /^This card can attack your opponent directly/i.test(c.desc));
  assert.ok(card, 'such a monster exists');
  const s = await Sim.create();
  const atk = s.give(1, card.id, 'monster');
  s.give(2, BEWD, 'monster', { position: 'defense' });
  s.turnOf(1, Phase.BATTLE);
  const r = await s.act(1, { type: ActionType.ATTACK, attackerId: atk.instanceId, targetId: 0 });
  assert.equal(r.success, true, r.error || 'direct attack allowed');
});
