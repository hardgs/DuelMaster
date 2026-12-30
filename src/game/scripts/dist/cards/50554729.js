// GENERATED from 50554729.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50554729, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can add 1 \"Amorphage\" card from your Deck to your hand.",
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
            names: ["amorphage"],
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
}, { name: "Amorphage Infection" });
