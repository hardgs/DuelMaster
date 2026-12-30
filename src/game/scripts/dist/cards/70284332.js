// GENERATED from 70284332.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70284332, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card when that monster is removed from the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Tuner's Scheme" });
