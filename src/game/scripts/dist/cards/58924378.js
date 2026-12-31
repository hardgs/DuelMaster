// GENERATED from 58924378.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58924378, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Any monster that attacks a \"Watt\" monster loses 1000 ATK after damage calculation.",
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
        atk: -1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Wattcastle" });
