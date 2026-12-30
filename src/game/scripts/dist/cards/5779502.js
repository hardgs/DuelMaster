// GENERATED from 5779502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5779502, (c) => {
  c.quick({
    range: ["monster"],
    description: "negate the effects of all face-up monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.quick({
    range: ["monster"],
    description: "negate the effects of all face-up monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Underdog" });
