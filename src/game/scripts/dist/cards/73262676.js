// GENERATED from 73262676.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73262676, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy it and distribute new A-Counters equal to its Level among your opponent's face-up monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "\"A\" Cell Scatter Burst" });
