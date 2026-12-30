// GENERATED from 18816758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18816758, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy that target.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Infestation Wave" });
