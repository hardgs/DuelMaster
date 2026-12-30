// GENERATED from 58531587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58531587, (c) => {
  c.quick({
    range: ["monster"],
    description: "Special Summon those targets.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Bubble Bringer" });
