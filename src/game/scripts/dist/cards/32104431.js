// GENERATED from 32104431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32104431, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Buster Blader\" monster from the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            names: ["buster blader"],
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
}, { name: "Destruction Sword Memories" });
