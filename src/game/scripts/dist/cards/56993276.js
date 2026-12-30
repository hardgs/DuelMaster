// GENERATED from 56993276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56993276, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the Summon and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "event",
        },
      });
    },
  });
}, { name: "Wattcancel" });
