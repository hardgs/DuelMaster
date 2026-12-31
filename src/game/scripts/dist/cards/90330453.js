// GENERATED from 90330453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90330453, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy all face-up Spellcaster-Type monsters on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Spellcaster",
            kind: "monster",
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
}, { name: "Last Day of Witch" });
