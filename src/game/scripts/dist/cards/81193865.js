// GENERATED from 81193865.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81193865, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent cannot activate cards or effects during your Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Super Strident Blaze" });
