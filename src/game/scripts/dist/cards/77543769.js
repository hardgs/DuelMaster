// GENERATED from 77543769.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77543769, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the activation",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Centur-Ion True Awakening" });
