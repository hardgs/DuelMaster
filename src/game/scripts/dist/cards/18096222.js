// GENERATED from 18096222.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18096222, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "It gains 700 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 700,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Gemini Booster" });
