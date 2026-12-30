// GENERATED from 68353324.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68353324, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 3 or lower \"Nimble\" monster from your Deck or GY.",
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
            names: ["nimble"],
            levelMax: 3,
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
}, { name: "Nimble Beaver" });
