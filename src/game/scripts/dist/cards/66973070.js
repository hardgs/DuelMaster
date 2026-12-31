// GENERATED from 66973070.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66973070, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 Insect-Type monster to have this card gain 500 ATK until the end of the turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Insect",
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
}, { name: "Dreadscythe Harvester" });
