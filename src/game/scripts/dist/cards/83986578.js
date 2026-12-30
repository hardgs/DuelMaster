// GENERATED from 83986578.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83986578, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy those monsters with 1400 or less ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "King Tiger Wanghu" });
