// The WebSocket layer must turn engine prompts into protobuf messages and feed answers back.
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';

process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-test-')), 'p.db');
const { Sim } = await import('../src/game/scripting/testkit.js');
const { WebSocketHandler } = await import('../src/websocket/handler.js');
const { decodeServerMessage, MessageType } = await import('../src/websocket/protobuf.js');

function fakeHandler(sim) {
  const handler = Object.create(WebSocketHandler.prototype);
  handler.userSockets = new Map(); handler.clients = new Map(); handler.duels = new Map(); handler.userDuel = new Map();
  handler.lobbyClients = new Set();
  const inbox = { 1: [], 2: [] };
  for (const id of [1, 2]) {
    const ws = { readyState: 1, send: (d) => inbox[id].push(decodeServerMessage(new Uint8Array(d))) };
    handler.userSockets.set(id, ws); handler.clients.set(ws, { userId: id, username: 'P' + id });
  }
  sim.d.players = new Set([1, 2]);
  handler.registerDuel(sim.d);
  return { handler, inbox };
}
const lastPrompt = (box) => [...box].reverse().find((m) => m.duelUpdate?.prompt?.type)?.duelUpdate.prompt;

test('select-card prompt reaches the player and the answer resolves the effect', async () => {
  const sim = await Sim.create();
  const { handler, inbox } = fakeHandler(sim);
  const victim = sim.give(2, 89631139, 'monster'), other = sim.give(2, 5053103, 'monster');
  const mst = sim.give(1, 54652250, 'monster', { faceUp: false }); // Man-Eater Bug
  sim.d.promptFn = (player, req) => handler.askPlayer(sim.d, player, req);

  const done = sim.flipSummon(1, mst);
  await new Promise((r) => setTimeout(r, 20));
  const prompt = lastPrompt(inbox[1]);
  assert.ok(prompt, 'player 1 got a prompt');
  assert.equal(prompt.type, 2); // SELECT_CARD
  assert.equal(prompt.selectCard.cards.length, 3); // both opponent monsters + the bug itself
  assert.ok(prompt.promptId > 0);
  assert.equal(lastPrompt(inbox[2]), undefined, 'the opponent does not see the prompt');
  assert.ok(inbox[2].some((m) => m.duelUpdate?.state.promptPlayer === 1), 'but is told who is deciding');

  handler.handlePromptResponse(handler.userSockets.get(1), { userId: 1 }, { promptId: prompt.promptId, selectedCardIds: [victim.instanceId] });
  const r = await done;
  assert.equal(r.success, true);
  assert.equal(sim.where(victim), 'grave');
  assert.equal(sim.where(other), 'monster');
});

test('a stale or foreign answer is ignored', async () => {
  const sim = await Sim.create();
  const { handler, inbox } = fakeHandler(sim);
  sim.give(2, 89631139, 'monster');
  const bug = sim.give(1, 54652250, 'monster', { faceUp: false });
  sim.d.promptFn = (player, req) => handler.askPlayer(sim.d, player, req);
  const done = sim.flipSummon(1, bug);
  await new Promise((r) => setTimeout(r, 20));
  const prompt = lastPrompt(inbox[1]);
  handler.handlePromptResponse(handler.userSockets.get(2), { userId: 2 }, { promptId: prompt.promptId, selectedCardIds: [] }); // wrong player
  handler.handlePromptResponse(handler.userSockets.get(1), { userId: 1 }, { promptId: prompt.promptId + 99, selectedCardIds: [] }); // stale id
  assert.ok(sim.d.pending, 'still waiting for the real answer');
  const target = sim.st(2).field.monsterZones[0];
  handler.handlePromptResponse(handler.userSockets.get(1), { userId: 1 }, { promptId: prompt.promptId, selectedCardIds: [target.instanceId] });
  await done;
  assert.equal(sim.where(target), 'grave');
});

test('chain prompt: the opponent is asked to respond and can pass', async () => {
  const sim = await Sim.create();
  const { handler, inbox } = fakeHandler(sim);
  const jammer = sim.give(2, 77414722, 'spell');
  sim.give(2, 5053103); // a card to discard for the cost
  sim.d.promptFn = (player, req) => handler.askPlayer(sim.d, player, req);
  sim.give(2, 89631139, 'monster');
  const done = sim.activate(1, sim.give(1, 12580477)); // Raigeki
  await new Promise((r) => setTimeout(r, 20));
  const prompt = lastPrompt(inbox[2]);
  assert.equal(prompt.type, 1); // CHAIN
  assert.equal(prompt.chainOptions.length, 1);
  handler.handlePromptResponse(handler.userSockets.get(2), { userId: 2 }, { promptId: prompt.promptId, yes: false });
  await done;
  assert.equal(sim.count(2, 'monster'), 0, 'Raigeki resolved');
  assert.equal(sim.where(jammer), 'spell');
});
