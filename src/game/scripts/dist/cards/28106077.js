// GENERATED from 28106077.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28106077, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 500 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 500,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Cestus of Dagla" });
