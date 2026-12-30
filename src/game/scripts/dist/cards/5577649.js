// GENERATED from 5577649.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5577649, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy all face-up Spell/Trap Cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spelltrap",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Scrap Crash" });
