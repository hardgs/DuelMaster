// GENERATED from 25769732.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25769732, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 300 ATK/DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 300,
        def: 300,
        dur: "permanent",
      });
    },
  });
}, { name: "Machine Conversion Factory" });
