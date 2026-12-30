// GENERATED from 98978921.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98978921, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 4 or lower Normal Monster from your hand to your zone this card points to.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            levelMax: 4,
            isNormal: true,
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
}, { name: "Link Spider" });
