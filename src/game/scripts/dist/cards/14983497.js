// GENERATED from 14983497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14983497, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon it.",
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
}, { name: "Mist Valley Baby Roc" });
