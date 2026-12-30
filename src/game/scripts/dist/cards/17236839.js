// GENERATED from 17236839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17236839, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy it during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Flash Fusion" });
