// GENERATED from 40143123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40143123, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 \"Constellar\" monster from your hand in face-up Defense Position.",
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
            faceUp: true,
            pos: "defense",
            names: ["constellar"],
            level: 5,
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
}, { name: "Constellar Virgo" });
