// GENERATED from 11961740.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11961740, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy this card and add the removed card to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Different Dimension Capsule" });
