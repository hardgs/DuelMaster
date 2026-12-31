// GENERATED from 58268433.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58268433, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is changed from Attack Position to face-up Defense Position, destroy 1 monster on your opponent's side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Blade Rabbit" });
