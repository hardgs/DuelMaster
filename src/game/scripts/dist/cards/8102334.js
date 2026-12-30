// GENERATED from 8102334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8102334, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of your opponent's Field Spells.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Gate Blocker" });
