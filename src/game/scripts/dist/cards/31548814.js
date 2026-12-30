// GENERATED from 31548814.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31548814, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon up to 3 \"Infernoid\" monsters from your Deck, whose total Levels exactly equal 8, ignoring their Summoning conditions.",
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
            names: ["infernoid"],
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Void Feast" });
