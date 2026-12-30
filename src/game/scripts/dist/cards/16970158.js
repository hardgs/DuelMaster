// GENERATED from 16970158.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16970158, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the effect of that \"Monster Reborn\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Call of the Grave" });
