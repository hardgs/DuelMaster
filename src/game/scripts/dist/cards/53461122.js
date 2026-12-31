// GENERATED from 53461122.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53461122, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can be treated as 2 Tributes for the Tribute Summon of an EARTH Normal Monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            attribute: "EARTH",
            kind: "monster",
            isNormal: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Earth Effigy" });
