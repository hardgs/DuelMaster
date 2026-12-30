// GENERATED from 93451636.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93451636, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 4 or lower \"Wind-Up\" monster from your Deck.",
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
            attribute: "WIND",
            names: ["wind-up"],
            levelMax: 4,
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
}, { name: "Wind-Up Honeybee" });
