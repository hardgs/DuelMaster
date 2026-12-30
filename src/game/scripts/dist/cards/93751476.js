// GENERATED from 93751476.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93751476, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 4 \"Fire Fist\" monster from your Deck, except \"Brotherhood of the Fire Fist - Caribou\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            attribute: "FIRE",
            names: ["fire fist"],
            exclude: "brotherhood of the fire fist - caribou",
            level: 4,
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
}, { name: "Brotherhood of the Fire Fist - Caribou" });
