// GENERATED from 46089249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46089249, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy that monster, and both players take 1000 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Koa'ki Ring" });
