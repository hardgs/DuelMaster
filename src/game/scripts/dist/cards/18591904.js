// GENERATED from 18591904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18591904, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 5 cards from your hand. Destroy all cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 5,
        filter: [],
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Final Destiny" });
