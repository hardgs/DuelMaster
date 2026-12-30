// GENERATED from 37132349.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37132349, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 4 \"Ojama\" monsters from your hand in Attack Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            pos: "attack",
            names: ["ojama"],
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ojama Red" });
