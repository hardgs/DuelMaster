// GENERATED from 46910446.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46910446, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The equipped monster gains 800 ATK for each other face-up monster on the field that has the same name it does.",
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
        atk: 800,
        dur: "end_turn",
      });
    },
  });
}, { name: "Chthonian Alliance" });
