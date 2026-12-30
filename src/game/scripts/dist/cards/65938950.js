// GENERATED from 65938950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65938950, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, send this card to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Don't Slip, the Dogs of War" });
