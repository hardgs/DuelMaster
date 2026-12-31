// GENERATED from 69042950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69042950, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Each player can Special Summon 1 monster from their hand with the same Level as 1 face-up Level 4 or lower monster they control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            levelMax: 4,
            faceUp: true,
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
}, { name: "Crashbug Road" });
