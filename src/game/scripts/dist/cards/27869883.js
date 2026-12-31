// GENERATED from 27869883.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27869883, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 face-up DARK monster you control to inflict 800 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            attribute: "DARK",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Shadowpriestess of Ohm" });
