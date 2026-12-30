// GENERATED from 57201737.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57201737, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Its ATK becomes 3000, and its effects are negated, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 3000,
      });
    },
  });
}, { name: "Leodrake's Mane" });
