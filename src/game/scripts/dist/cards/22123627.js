// GENERATED from 22123627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22123627, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 3 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Moray of Greed" });
