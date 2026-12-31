// GENERATED from 50323155.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50323155, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When your opponent would Special Summon exactly 1 monster: Negate the Special Summon, and if you do, destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Black Horn of Heaven" });
