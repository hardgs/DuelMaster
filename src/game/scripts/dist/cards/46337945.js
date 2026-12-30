// GENERATED from 46337945.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46337945, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "return them to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Aquamirror Meditation" });
