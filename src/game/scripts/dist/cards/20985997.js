// GENERATED from 20985997.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20985997, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy 1 face-up monster with an A-Counter(s), and then inflict 1000 damage to each player.",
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
}, { name: "Detonator Circle \"A\"" });
