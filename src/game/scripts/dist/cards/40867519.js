// GENERATED from 40867519.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40867519, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of all Continuous Spell Cards and Continuous Trap Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Silent Insect" });
