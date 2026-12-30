// GENERATED from 7477101.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7477101, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add 1 monster from your Deck to your hand with the same Type or Attribute as that monster, and the same Level as that monster's Rank",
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
}, { name: "Seventh Tachyon" });
