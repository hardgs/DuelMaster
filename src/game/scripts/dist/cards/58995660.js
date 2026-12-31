// GENERATED from 58995660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58995660, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "Once per turn, when an attack is declared involving your monster: You can roll a six-sided die and apply this effect to that monster you control based on the result until the end of this turn. If you activated this effect when an attack was declared involving 2 monsters in the same column, you choos",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Early Palm Gets the Win" });
