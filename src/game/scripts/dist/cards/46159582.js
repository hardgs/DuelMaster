// GENERATED from 46159582.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46159582, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "return that target to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Gishki Aquamirror" });
