// GENERATED from 37120512.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37120512, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 400 ATK and loses 200 DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 400,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Sword of Dark Destruction" });
