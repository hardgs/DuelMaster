// GENERATED from 6150044.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6150044, (c) => {
  c.ignition({
    range: ["monster"],
    description: "negate the effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Arcana Knight Joker" });
