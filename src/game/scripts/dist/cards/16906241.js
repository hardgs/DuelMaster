// GENERATED from 16906241.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16906241, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Constellar\" monster from your hand in face-up Defense Position.",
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
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Constellar Alrescha" });
