// GENERATED from 40830387.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40830387, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy the monster it battled.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Ancient Gear Fist" });
