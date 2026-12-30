// GENERATED from 36607978.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36607978, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 300 ATK and DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Mystical Moon" });
