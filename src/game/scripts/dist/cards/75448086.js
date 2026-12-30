// GENERATED from 75448086.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75448086, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, add up to 2 \"Generaider\" Spells/Traps with different names from each other from your Deck to your hand, except \"Generaider Boss Quest\".",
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
            names: ["generaider"],
            exclude: "deck",
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Generaider Boss Quest" });
