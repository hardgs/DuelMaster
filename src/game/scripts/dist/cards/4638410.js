// GENERATED from 4638410.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4638410, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 monster to activate this card. All face-up monsters on the field that you own are unaffected by other Trap Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
}, { name: "Tyrant's Temper" });
