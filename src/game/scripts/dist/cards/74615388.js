// GENERATED from 74615388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74615388, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Special Summon 1 non-Fairy \"Generaider\" Xyz Monster from your Extra Deck",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["generaider"],
            isXyz: true,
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
}, { name: "Laevatein, Generaider Boss of Shadows" });
