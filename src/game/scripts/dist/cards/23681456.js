// GENERATED from 23681456.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23681456, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon any number of \"Madolche\" monsters from your hand, but shuffle them into the Deck during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["madolche"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Madolchepalooza" });
