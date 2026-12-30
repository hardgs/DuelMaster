// GENERATED from 3492538.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3492538, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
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
}, { name: "Insect Armor with Laser Cannon" });
