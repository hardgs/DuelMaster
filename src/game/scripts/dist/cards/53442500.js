// GENERATED from 53442500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53442500, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If your LP are lower than 100: Draw 2 cards, then, if your LP are lower than 10, draw 2 additional cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "End of the Line" });
