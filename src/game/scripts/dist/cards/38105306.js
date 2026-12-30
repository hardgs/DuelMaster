// GENERATED from 38105306.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38105306, (c) => {
  c.activate({
    description: "You can send this card to the GY, then make your opponent discard as many cards as possible, up to the number of counters that were on this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Life Shaver" });
