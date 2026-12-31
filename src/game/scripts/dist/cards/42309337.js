// GENERATED from 42309337.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42309337, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation of a Counter Trap Card, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Counter Counter" });
