// GENERATED from 11819473.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11819473, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 card from your Deck to your hand that has a coin tossing effect, except \"Arcana Reading\".",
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
            names: ["arcana reading"],
            exclude: "arcana reading",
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
}, { name: "Arcana Reading" });
