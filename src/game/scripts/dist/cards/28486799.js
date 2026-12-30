// GENERATED from 28486799.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28486799, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 1 card for every 1000 damage you took.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Backup Squad" });
