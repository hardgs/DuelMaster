// GENERATED from 51303014.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51303014, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon up to 2 Level 3 or lower LIGHT monsters from your hand.",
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
            attribute: "LIGHT",
            levelMax: 3,
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Wattsychic Fighting Porter" });
