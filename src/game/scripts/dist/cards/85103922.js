// GENERATED from 85103922.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85103922, (c) => {
  c.quick({
    range: ["monster"],
    description: "Special Summon it.",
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
}, { name: "Artifact Moralltach" });
