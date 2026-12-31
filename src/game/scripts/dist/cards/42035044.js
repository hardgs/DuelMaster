// GENERATED from 42035044.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42035044, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot declare an attack unless you Tribute 1 monster.",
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
}, { name: "Panther Warrior" });
