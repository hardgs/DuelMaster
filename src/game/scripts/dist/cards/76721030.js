// GENERATED from 76721030.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76721030, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 2 monsters. Effects of Effect Monsters that activate in the hand or on the field cannot be activated.",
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
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Tyrant's Tirade" });
