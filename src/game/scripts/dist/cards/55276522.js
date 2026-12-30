// GENERATED from 55276522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(55276522, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 3 \"Ryu-Ge\" monsters with different Types, 1 each from your Deck, GY, and banishment.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["ryu-ge"],
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ryu-Ge War Zone" });
