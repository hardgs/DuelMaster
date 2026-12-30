// GENERATED from 41927278.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41927278, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send this card to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Double-Edged Sword" });
