// GENERATED from 21347668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21347668, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Purrely Sleepy Memory" });
