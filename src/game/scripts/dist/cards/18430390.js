// GENERATED from 18430390.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18430390, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "when a Trap Card is activated (except during the Damage Step): You can return this face-up card from the field to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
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
}, { name: "Winged Rhynos" });
