// GENERATED from 6112401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6112401, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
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
}, { name: "At One With the Sword" });
