// GENERATED from 18605135.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18605135, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card when \"Umi\" leaves the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Tornado Wall" });
