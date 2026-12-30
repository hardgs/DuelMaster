// GENERATED from 45221020.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45221020, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 Normal Monster from your Deck, whose Level equals the number of cards banished to activate this effect.",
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
}, { name: "Treasure Panda" });
