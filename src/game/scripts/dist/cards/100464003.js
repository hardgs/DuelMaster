// GENERATED from 100464003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(100464003, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 Level 4 or lower monster from your hand.",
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
  c.ignition({
    range: ["monster"],
    description: "Draw 5 cards instead of 1 for your normal draw during your next Draw Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 5,
        who: "me",
      });
    },
  });
}, { name: "Craydeath the Four Dimensional Dragon" });
