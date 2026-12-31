// GENERATED from 73134082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73134082, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 600 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Final Flame" });
