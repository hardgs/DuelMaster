// GENERATED from 28776350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28776350, (c) => {
  c.ignition({
    range: ["monster"],
    description: "add them to your hand, also send the remaining cards to the GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Akashic Magician" });
