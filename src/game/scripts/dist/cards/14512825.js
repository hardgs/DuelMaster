// GENERATED from 14512825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14512825, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Your opponent cannot target \"Golden Castle of Stromberg\" you control with card effects, also it cannot be destroyed by card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
    },
  });
}, { name: "Pumpkin Carriage" });
