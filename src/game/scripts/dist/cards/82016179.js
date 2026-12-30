// GENERATED from 82016179.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82016179, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 3 cards, then, if you have a \"Sylvan\" card in your hand",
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
}, { name: "Sylvan Charity" });
