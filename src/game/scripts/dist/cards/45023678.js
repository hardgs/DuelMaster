// GENERATED from 45023678.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45023678, (c) => {
  c.ignition({
    range: ["monster"],
    description: "After a Chain with 3 or more Links resolves, destroy 1 card on your opponent's side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Lightning Punisher" });
