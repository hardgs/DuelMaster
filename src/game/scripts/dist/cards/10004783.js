// GENERATED from 10004783.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10004783, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 800 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Crystal Release" });
