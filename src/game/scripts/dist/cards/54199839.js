// GENERATED from 54199839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54199839, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "draw 1 card",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.activate({
    description: "You can add 1 \"Metaphys\" card from your Deck to your hand, except \"Metaphys Ascension\".",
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
            names: ["metaphys"],
            exclude: "metaphys ascension",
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
}, { name: "Metaphys Ascension" });
