// GENERATED from 5220687.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5220687, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 3 or lower Beast-Type monster from your Deck in face-down Defense Position.",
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
}, { name: "Super-Nimble Mega Hamster" });
