// Scenario tests for card scripts: real engine, compiled Lua scripts.   npm run test:lua
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';

process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-test-')), 'cards.db');
const { Sim, Phase } = await import('../src/game/scripting/testkit.js');

// ids used below
const BLUE_EYES = 89631139, BATTLE_OX = 5053103, CELTIC = 91152256, DARK_MAGICIAN = 46986414, GAIA = 6368038;
const POT = 55144522, RAIGEKI = 12580477, DARK_HOLE = 53129443, MST = 5318639, REBORN = 83764719, HINOTAMA = 46130346;
const MAN_EATER = 54652250, SANGAN = 26202165, MIRROR_FORCE = 44095762, TRAP_HOLE = 4206964, MAGIC_JAMMER = 77414722;
const GAIA_POWER = 56594520, PENDANT = 65169794, JINZO = 77585513, SWORDS = 72302403, DMG = 38033121, FISSURE = 66788016;
const CHARITY = 79571449, CALL = 97077563, TORRENTIAL = 53582587, TOMATO = 83011278, CYBER_DRAGON = 70095154, CYBER_JAR = 34124316;

test('Pot of Greed: draws 2, goes to the Graveyard', async () => {
  const s = await Sim.create();
  const pot = s.give(1, POT);
  const r = await s.activate(1, pot);
  assert.equal(r.success, true, r.error);
  assert.equal(s.count(1, 'hand'), 2);
  assert.equal(s.where(pot), 'grave');
});

test('Raigeki destroys only the opponent\'s monsters', async () => {
  const s = await Sim.create();
  s.give(1, BATTLE_OX, 'monster'); s.give(2, BLUE_EYES, 'monster'); s.give(2, CELTIC, 'monster');
  assert.equal((await s.activate(1, s.give(1, RAIGEKI))).success, true);
  assert.equal(s.count(2, 'monster'), 0);
  assert.equal(s.count(2, 'grave'), 2);
  assert.equal(s.count(1, 'monster'), 1);
});

test('Dark Hole destroys every monster', async () => {
  const s = await Sim.create();
  s.give(1, BATTLE_OX, 'monster'); s.give(2, BLUE_EYES, 'monster');
  await s.activate(1, s.give(1, DARK_HOLE));
  assert.equal(s.count(1, 'monster') + s.count(2, 'monster'), 0);
});

test('Hinotama inflicts 500 damage', async () => {
  const s = await Sim.create();
  await s.activate(1, s.give(1, HINOTAMA));
  assert.equal(s.lp(2), 7500);
});

test('Mystical Space Typhoon: player picks the target; it is a Quick-Play so it can be used from the set position', async () => {
  const s = await Sim.create();
  const trapA = s.give(2, MIRROR_FORCE, 'spell');
  const trapB = s.give(2, TRAP_HOLE, 'spell');
  s.answer(s.pick(trapB));
  const r = await s.activate(1, s.give(1, MST));
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(trapB), 'grave');
  assert.equal(s.where(trapA), 'spell');
});

test('Monster Reborn revives from either Graveyard', async () => {
  const s = await Sim.create();
  const target = s.give(2, BLUE_EYES, 'grave');
  s.answer(s.pick(target));
  const r = await s.activate(1, s.give(1, REBORN));
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(target), 'monster');
  assert.equal(target.owner, 2);
});

test('activation is refused when the condition is not met (Raigeki with no targets)', async () => {
  const s = await Sim.create();
  const r = await s.activate(1, s.give(1, RAIGEKI));
  assert.equal(r.success, false);
});

test('Graceful Charity: draws 3 then the chosen 2 cards are discarded', async () => {
  const s = await Sim.create();
  const a = s.give(1, BATTLE_OX), b = s.give(1, CELTIC);
  s.answer(s.pick(a, b));
  await s.activate(1, s.give(1, CHARITY));
  assert.equal(s.count(1, 'hand'), 3 + 2 - 2); // had 2 cards + 3 drawn - 2 discarded
  assert.equal(s.where(a), 'grave');
  assert.equal(s.where(b), 'grave');
});

test('Man-Eater Bug: FLIP effect destroys the chosen monster', async () => {
  const s = await Sim.create();
  const bug = s.give(1, MAN_EATER, 'monster', { faceUp: false });
  const victim = s.give(2, BLUE_EYES, 'monster');
  s.answer(s.pick(victim));
  const r = await s.flipSummon(1, bug);
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(victim), 'grave');
});

test('Sangan: destroyed by battle -> adds a monster with 1500 or less ATK from the Deck', async () => {
  const s = await Sim.create();
  const sangan = s.give(1, SANGAN, 'monster');
  const small = s.give(1, 15025844, 'deck'); // Mystical Elf (800 ATK)
  s.give(1, BLUE_EYES, 'deck');
  const attacker = s.give(2, BLUE_EYES, 'monster');
  s.turnOf(2, Phase.BATTLE);
  s.answer(s.yes(), s.pick(small));
  const r = await s.attack(2, attacker, sangan);
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(sangan), 'grave');
  assert.equal(s.where(small), 'hand');
});

test('Mystic Tomato: destroyed by battle -> Special Summons a DARK monster (<=1500 ATK) from the Deck', async () => {
  const s = await Sim.create();
  const tomato = s.give(1, TOMATO, 'monster');
  const dark = s.give(1, 41392891, 'deck'); // Feral Imp: DARK 1300
  const attacker = s.give(2, BLUE_EYES, 'monster');
  s.turnOf(2, Phase.BATTLE);
  s.answer(s.yes(), s.pick(dark));
  await s.attack(2, attacker, tomato);
  assert.equal(s.where(dark), 'monster');
});

test('Mirror Force (set trap): triggers on the opponent\'s attack and destroys attackers', async () => {
  const s = await Sim.create();
  const mf = s.give(1, MIRROR_FORCE, 'spell');
  s.give(1, CELTIC, 'monster', { position: 'defense' });
  const a1 = s.give(2, BLUE_EYES, 'monster'), a2 = s.give(2, BATTLE_OX, 'monster');
  s.turnOf(2, Phase.BATTLE);
  s.answer(s.yes());
  const r = await s.attack(2, a1, s.st(1).field.monsterZones[0]);
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(a1), 'grave');
  assert.equal(s.where(a2), 'grave');
  assert.equal(s.where(mf), 'grave');
  assert.equal(s.lp(1), 8000);
});

test('Mirror Force can be declined', async () => {
  const s = await Sim.create();
  const mf = s.give(1, MIRROR_FORCE, 'spell');
  const a1 = s.give(2, BLUE_EYES, 'monster');
  s.turnOf(2, Phase.BATTLE);
  s.answer(s.no());
  await s.attack(2, a1);
  assert.equal(s.where(mf), 'spell');
  assert.equal(s.lp(1), 5000); // took the 3000 direct attack
});

test('a Trap cannot be used the turn it was Set', async () => {
  const s = await Sim.create();
  const mf = s.give(1, MIRROR_FORCE, 'spell');
  mf.setTurn = s.d.turnNumber; // set this very turn
  const a1 = s.give(2, BLUE_EYES, 'monster');
  s.turnOf(2, Phase.BATTLE);
  await s.attack(2, a1);
  assert.equal(s.prompts.length, 0);
  assert.equal(s.lp(1), 5000);
});

test('Trap Hole destroys a strong monster as it is Normal Summoned', async () => {
  const s = await Sim.create();
  s.give(1, TRAP_HOLE, 'spell');
  const ox = s.give(2, BATTLE_OX);
  s.turnOf(2);
  s.answer(s.yes());
  await s.summon(2, ox);
  assert.equal(s.where(ox), 'grave');
});

test('Magic Jammer responds to a Spell: pays the cost, negates and destroys it', async () => {
  const s = await Sim.create();
  const jammer = s.give(1, MAGIC_JAMMER, 'spell');
  const discard = s.give(1, CELTIC);
  s.give(2, BATTLE_OX, 'monster'); // so Raigeki has a legal target... on player 1's side? no: p2 casts, target is p1's
  s.give(1, BATTLE_OX, 'monster');
  const raigeki = s.give(2, RAIGEKI);
  s.turnOf(2);
  s.answer(s.chain(0), s.pick(discard)); // chain prompt (respond), then pick the discard cost
  await s.activate(2, raigeki);
  assert.equal(s.count(1, 'monster'), 1, 'Raigeki was negated');
  assert.equal(s.where(raigeki), 'grave');
  assert.equal(s.where(jammer), 'grave');
  assert.equal(s.where(discard), 'grave');
});

test('Gaia Power: EARTH monsters gain 500 ATK and lose 400 DEF (continuous effect)', async () => {
  const s = await Sim.create();
  const gaia = s.give(1, GAIA, 'monster'); // Gaia The Fierce Knight: EARTH 2300/2100
  const ox = s.give(1, BATTLE_OX, 'monster'); // EARTH 1700/1000
  const dragon = s.give(2, BLUE_EYES, 'monster'); // LIGHT
  const base = s.atk(gaia);
  await s.activate(1, s.give(1, GAIA_POWER));
  assert.equal(s.atk(gaia), base + 500);
  assert.equal(s.def(ox), 600);
  assert.equal(s.atk(dragon), 3000);
});

test('Black Pendant: equip bonus, 500 damage when it goes to the Graveyard, destroyed with its monster', async () => {
  const s = await Sim.create();
  const ox = s.give(1, BATTLE_OX, 'monster');
  s.answer(s.pick(ox));
  const pendant = s.give(1, PENDANT);
  await s.activate(1, pendant);
  assert.equal(s.atk(ox), 2200);
  // the equipped monster leaves -> the equip is destroyed -> 500 damage
  await s.activate(1, s.give(1, DARK_HOLE));
  assert.equal(s.where(pendant), 'grave');
  assert.equal(s.lp(2), 7500);
});

test('Jinzo: Trap Cards cannot be activated while it is face-up', async () => {
  const s = await Sim.create();
  s.give(1, JINZO, 'monster', { faceUp: true });
  s.give(2, MIRROR_FORCE, 'spell');
  const attacker = s.give(1, BLUE_EYES, 'monster');
  s.turnOf(1, Phase.BATTLE);
  await s.attack(1, attacker);
  assert.equal(s.prompts.length, 0, 'the Trap never got a chance to trigger');
  assert.equal(s.lp(2), 5000);
});

test('Swords of Revealing Light: opponent monsters cannot attack, flips them face-up, expires after 3 turns', async () => {
  const s = await Sim.create();
  const down = s.give(2, BLUE_EYES, 'monster', { faceUp: false });
  const swords = s.give(1, SWORDS);
  await s.activate(1, swords);
  assert.equal(down.faceUp, true);
  s.turnOf(2, Phase.BATTLE);
  const r = await s.attack(2, down);
  assert.equal(r.success, false);
  assert.match(r.error, /cannot attack/);
  for (let i = 0; i < 3; i++) { s.d.script.emit('turn_end', { player: 2 }); await s.d.script.flush(); }
  assert.equal(s.where(swords), 'grave');
});

test('Dark Magician Girl gains 300 ATK per Dark Magician in either Graveyard', async () => {
  const s = await Sim.create();
  const girl = s.give(1, DMG, 'monster');
  const base = s.atk(girl);
  s.give(1, DARK_MAGICIAN, 'grave'); s.give(2, DARK_MAGICIAN, 'grave');
  assert.equal(s.atk(girl), base + 600);
});

test('Fissure destroys the weakest face-up monster', async () => {
  const s = await Sim.create();
  const weak = s.give(2, CELTIC, 'monster'), strong = s.give(2, BLUE_EYES, 'monster');
  await s.activate(1, s.give(1, FISSURE));
  assert.equal(s.where(weak), 'grave');
  assert.equal(s.where(strong), 'monster');
});

test('Call of the Haunted: revives, and the monster is destroyed when the trap is destroyed', async () => {
  const s = await Sim.create();
  const call = s.give(1, CALL, 'spell');
  const dead = s.give(1, BLUE_EYES, 'grave');
  s.answer(s.pick(dead));
  const r = await s.activate(1, call);
  assert.equal(r.success, true, r.error);
  assert.equal(s.where(dead), 'monster');
  assert.equal(s.where(call), 'spell', 'continuous traps stay on the field');
  s.turnOf(2);
  await s.activate(2, s.give(2, MST)); // the opponent destroys the trap (prompt auto-picks the only target)
  assert.equal(s.where(call), 'grave');
  assert.equal(s.where(dead), 'grave');
});

test('Torrential Tribute destroys every monster when any monster is summoned', async () => {
  const s = await Sim.create();
  s.give(1, TORRENTIAL, 'spell');
  const mine = s.give(1, CELTIC, 'monster');
  const ox = s.give(2, BATTLE_OX);
  s.turnOf(2);
  s.answer(s.yes());
  await s.summon(2, ox);
  assert.equal(s.where(mine), 'grave');
  assert.equal(s.where(ox), 'grave');
});

test('Cyber Dragon Special Summons itself from the hand only when the opponent has a monster and you have none', async () => {
  const s = await Sim.create();
  const dragon = s.give(1, CYBER_DRAGON);
  assert.equal((await s.activate(1, dragon)).success, false);
  s.give(2, BLUE_EYES, 'monster');
  assert.equal((await s.activate(1, dragon)).success, true);
  assert.equal(s.where(dragon), 'monster');
});

test('Cyber Jar: destroys all monsters, then excavated Level 4 or lower monsters are summoned', async () => {
  const s = await Sim.create();
  const jar = s.give(1, CYBER_JAR, 'monster', { faceUp: false });
  const victim = s.give(2, BLUE_EYES, 'monster');
  for (let i = 0; i < 5; i++) s.give(1, BATTLE_OX, 'deck'); // top 5 of player 1: all Level 4
  await s.flipSummon(1, jar);
  assert.equal(s.where(victim), 'grave');
  assert.equal(s.where(jar), 'grave');
  assert.ok(s.count(1, 'monster') >= 1);
});

test('once-per-turn limits are enforced per effect', async () => {
  const s = await Sim.create();
  const { getScript } = await import('../src/game/scripting/registry.js');
  assert.ok(getScript(POT));
  const effect = { limit: { count: 1, per: 'turn', scope: 'name' }, cardId: 1, id: 'e0' };
  const raw = { instanceId: 99 };
  assert.equal(s.d.script.limitOk(effect, raw, 1), true);
  s.d.script.markUsed(effect, raw, 1);
  assert.equal(s.d.script.limitOk(effect, raw, 1), false);
  s.d.turnNumber++;
  assert.equal(s.d.script.limitOk(effect, raw, 1), true);
});
