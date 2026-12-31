// GENERATED from 9628664.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9628664, (c) => {
  c.ignition({
    range: ["monster"],
    description: "After a Chain with 3 or more Links resolves, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Iris, the Earth Mother" });
