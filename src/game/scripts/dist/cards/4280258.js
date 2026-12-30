// GENERATED from 4280258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4280258, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, negate the activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Apollousa, Bow of the Goddess" });
