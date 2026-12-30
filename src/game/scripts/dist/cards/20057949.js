// GENERATED from 20057949.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20057949, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon up to 2 \"Fortune Lady\" monsters from your hand during your next Standby Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["fortune lady"],
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Inherited Fortune" });
