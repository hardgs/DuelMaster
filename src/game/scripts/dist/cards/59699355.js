// GENERATED from 59699355.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59699355, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only during damage calculation, if a Defense Position \"Scrap\" monster on the field is being attacked. It gains 2000 DEF and is destroyed at the end of the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        dur: "end_turn",
        def: 2000,
      });
    },
  });
}, { name: "Scrap Rage" });
