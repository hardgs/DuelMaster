// GENERATED from 15083304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15083304, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 3 cards",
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
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Danger! Zone" });
