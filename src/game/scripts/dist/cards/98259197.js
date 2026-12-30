// GENERATED from 98259197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98259197, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 1000 ATK for each monster destroyed this way.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Ojamuscle" });
