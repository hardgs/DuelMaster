// GENERATED from 69313735.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69313735, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Tribute 1 Archfiend monster on your side of the field. During this turn, 1 \"Terrorking Archfiend\" on your side of the field can attack your opponent's Life Points directly.",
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
}, { name: "Checkmate" });
