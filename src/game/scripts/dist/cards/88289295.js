// GENERATED from 88289295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88289295, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only if you have no Synchro Monsters on your side of the field or in your Graveyard. Pay 1000 Life Points and select 1 face-up Synchro Monster your opponent controls. Take control of the selected monster until the End Phase of your turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Synchro Control" });
