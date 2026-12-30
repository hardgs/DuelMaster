// GENERATED from 54351224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54351224, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 1500 ATK and DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1500,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Ritual Weapon" });
