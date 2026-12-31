// GENERATED from 34002992.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34002992, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card. Until the end of this turn, whenever you would take damage you gain that amount of Life Points instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Rainbow Life" });
