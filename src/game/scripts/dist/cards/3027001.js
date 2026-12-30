// GENERATED from 3027001.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3027001, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Fake Trap" });
