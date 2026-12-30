// GENERATED from 24348804.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24348804, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Lose 1 Turn" });
