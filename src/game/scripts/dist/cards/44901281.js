// GENERATED from 44901281.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44901281, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the Summon of a monster, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "event",
        },
        approx: true,
      });
    },
  });
}, { name: "Saber Hole" });
