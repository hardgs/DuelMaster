// GENERATED from 76103675.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76103675, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 200 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Sparks" });
