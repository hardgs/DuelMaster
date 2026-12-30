// GENERATED from 2364438.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2364438, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Take 1 \"Mayakashi\" card from your Deck, except \"Mayakashi Return\", and either add it to your hand or send it to the GY.",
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
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            names: ["mayakashi"],
            exclude: "mayakashi return",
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
}, { name: "Mayakashi Return" });
