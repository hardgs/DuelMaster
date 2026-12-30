// GENERATED from 24878656.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24878656, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Toy Box" });
