// GENERATED from 70095046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70095046, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card by Tributing 1 monster that mentions \"Clear World\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["clear world"],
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
}, { name: "Clear Vicious Knight" });
