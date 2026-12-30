// GENERATED from 45016904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45016904, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 3 or higher Illusion monster from your hand or GY, or if you took 2000 or more damage",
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
            race: "Illusion",
            levelMin: 3,
          },
          n: {
            min: 2000,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Tao Tao the Chanter" });
