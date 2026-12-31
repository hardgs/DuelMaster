// GENERATED from 33206889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33206889, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When an attack is declared involving your \"Performage\" monster and an opponent's monster: You can make that opponent's monster lose 600 ATK.",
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
        atk: -600,
        dur: "end_turn",
      });
    },
  });
}, { name: "Performage Trapeze Witch" });
