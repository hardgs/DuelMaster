// GENERATED from 95026693.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95026693, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent draws 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Soul of Fire" });
