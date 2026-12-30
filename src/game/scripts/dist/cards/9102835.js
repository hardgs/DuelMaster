// GENERATED from 9102835.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9102835, (c) => {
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
  c.activate({
    range: ["hand"],
    description: "you can destroy this card instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Salamandra Fusion" });
