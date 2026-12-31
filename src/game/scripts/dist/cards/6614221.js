// GENERATED from 6614221.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6614221, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 monster, or no monsters, to Normal Summon (but not Set) this card.",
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
}, { name: "Fog King" });
