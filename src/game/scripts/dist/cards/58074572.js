// GENERATED from 58074572.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58074572, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Choose 1 player; that player gains 200 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 200,
        who: "me",
      });
    },
  });
}, { name: "Mooyan Curry" });
