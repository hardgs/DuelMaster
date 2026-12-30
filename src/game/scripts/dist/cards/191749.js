// GENERATED from 191749.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(191749, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Elemental HERO\" Normal Monster from your Deck.",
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
            names: ["elemental hero"],
            isNormal: true,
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
}, { name: "Hero Flash!!" });
