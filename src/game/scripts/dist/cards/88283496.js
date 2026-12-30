// GENERATED from 88283496.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88283496, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can return that monster to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Garmr of the Nordic Beasts" });
