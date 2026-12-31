// GENERATED from 63102017.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63102017, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 Defense Position monster on your opponent's side of the field and change it to Attack Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Stop Defense" });
