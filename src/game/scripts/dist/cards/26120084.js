// GENERATED from 26120084.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26120084, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the End Phase of this turn, return it to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Super Double Summon" });
