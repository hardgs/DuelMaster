// GENERATED from 10493654.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10493654, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, draw 3 cards.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "A.I. Contact" });
