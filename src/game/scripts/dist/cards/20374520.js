// GENERATED from 20374520.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20374520, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Return that monster to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Begone, Knave!" });
