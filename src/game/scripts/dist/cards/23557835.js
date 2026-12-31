// GENERATED from 23557835.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23557835, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 2000 Life Points. Both players Special Summon as many of their removed from play monsters as possible.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Dimension Fusion" });
