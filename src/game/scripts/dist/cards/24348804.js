// GENERATED from 24348804.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24348804, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate this card only if you currently control no Special Summoned monsters. While a monster is face-up on the field, negate its effects during the turn that monster was Special Summoned. If an Effect Monster(s) is Special Summoned in Attack Position: Change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Lose 1 Turn" });
