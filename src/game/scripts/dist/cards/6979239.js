// GENERATED from 6979239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6979239, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 500 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Woodland Sprite" });
