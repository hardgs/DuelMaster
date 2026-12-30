// GENERATED from 87313164.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87313164, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the activation and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Oh F!sh!" });
