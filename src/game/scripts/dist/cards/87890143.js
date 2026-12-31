// GENERATED from 87890143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87890143, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control an Xyz Monster: Add 1 \"Xyz\" card from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["xyz"],
            isXyz: true,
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
}, { name: "Generation Force" });
