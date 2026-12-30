// GENERATED from 29948294.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29948294, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, add 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your Deck to your hand.",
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
            names: ["fallen of albaz"],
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
}, { name: "Branded in High Spirits" });
