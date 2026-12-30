// GENERATED from 59156966.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59156966, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 500 ATK and 1500 DEF, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 500,
        def: 1500,
        dur: "permanent",
      });
    },
  });
}, { name: "Golden Gearbox" });
