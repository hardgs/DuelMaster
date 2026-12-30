// GENERATED from 94446564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94446564, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "banish them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Matching Outfits" });
