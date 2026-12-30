// GENERATED from 8279188.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8279188, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card during your opponent's 3rd End Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Depth Amulet" });
