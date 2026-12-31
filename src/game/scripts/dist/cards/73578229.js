// GENERATED from 73578229.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73578229, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "The face-up monster(s) with the highest ATK on the field is unaffected by the effects of Spell Cards. When \"Pole Position\" is removed from the field, destroy the face-up monster(s) with the highest ATK on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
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
}, { name: "Pole Position" });
