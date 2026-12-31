// GENERATED from 96631852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96631852, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 monster on your side of the field to activate this card. While you have 2 or more monsters on your side of the field, and all monsters on your side of the field are in Defense Position, the selected monster gains 700 DEF.",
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
        def: 700,
      });
    },
  });
}, { name: "Impenetrable Formation" });
