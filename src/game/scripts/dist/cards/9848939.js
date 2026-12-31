// GENERATED from 9848939.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9848939, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card to add 1 Gemini monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Woodland Archer" });
