// GENERATED from 92729410.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92729410, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 2 Beast-Type monster from your Deck in face-down Defense Position, except \"Baby Raccoon Ponpoko\".",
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
            faceUp: false,
            pos: "defense",
            race: "Beast",
            names: ["baby raccoon ponpoko"],
            exclude: "baby raccoon ponpoko",
            level: 2,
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
}, { name: "Baby Raccoon Ponpoko" });
