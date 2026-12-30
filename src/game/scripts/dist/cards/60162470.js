// GENERATED from 60162470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60162470, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Zero Extra Link" });
