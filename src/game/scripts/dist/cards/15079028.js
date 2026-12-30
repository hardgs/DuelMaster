// GENERATED from 15079028.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15079028, (c) => {
  c.ignition({
    range: ["monster"],
    description: "add 1 EARTH Fairy monster from your Deck to your hand, except \"World Soul - Carbon\".",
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
            race: "Fairy",
            attribute: "EARTH",
            names: ["world soul - carbon"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "World Soul - Carbon" });
