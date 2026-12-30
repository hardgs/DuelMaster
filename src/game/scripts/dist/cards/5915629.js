// GENERATED from 5915629.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5915629, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent draws 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "opponent",
      });
    },
  });
}, { name: "The Gift of Greed" });
