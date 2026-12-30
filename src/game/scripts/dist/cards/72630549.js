// GENERATED from 72630549.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72630549, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effect of a Monster Card that targets this 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Chaos Command Magician" });
