// GENERATED from 32086564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32086564, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Xyz Tribalrivals" });
