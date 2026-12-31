// GENERATED from 99518961.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99518961, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 200 points of damage to your opponent's Life Points for each card in your opponent's hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Restructer Revolution" });
