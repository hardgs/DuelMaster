// GENERATED from 60999392.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60999392, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Machina\" monster from your hand, except \"Machina Soldier\".",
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
            names: ["machina"],
            exclude: "machina soldier",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Machina Soldier" });
