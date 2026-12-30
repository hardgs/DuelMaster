// GENERATED from 94689206.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94689206, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add up to 3 Rock monsters from your Deck to your hand, whose total Levels equal 8.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Rock",
            exclude: "deck",
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Block Dragon" });
