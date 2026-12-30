// GENERATED from 79409334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79409334, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Change this card to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Black Stego" });
