// GENERATED from 14886469.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14886469, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 3 or lower Fiend-Type Tuner from your hand or Graveyard.",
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
            race: "Fiend",
            levelMax: 3,
            typeInc: "Tuner",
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
}, { name: "Red Sprinter" });
