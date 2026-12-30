// GENERATED from 6767771.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6767771, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can send the top 3 cards of your Deck to the GY, also, for the rest of this turn, all monsters your opponent controls lose 500 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can add 1 \"Tearlaments\" Trap from your Deck to your hand.",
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
            names: ["tearlaments"],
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
}, { name: "Tearlaments Scream" });
