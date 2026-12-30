// GENERATED from 91228233.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91228233, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Forest of Lost Flowers" });
