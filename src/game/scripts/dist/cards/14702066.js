// GENERATED from 14702066.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14702066, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 2 monsters to inflict 1500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Cannon Soldier MK-2" });
