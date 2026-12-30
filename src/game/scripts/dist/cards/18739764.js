// GENERATED from 18739764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18739764, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy it, and gain Life Points equal to its ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Destruct Potion" });
