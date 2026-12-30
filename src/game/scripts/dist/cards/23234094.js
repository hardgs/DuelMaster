// GENERATED from 23234094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23234094, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 6 or lower FIRE Dinosaur-Type monster from your hand.",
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
            race: "Dinosaur",
            attribute: "FIRE",
            levelMax: 6,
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
}, { name: "Evolsaur Elias" });
