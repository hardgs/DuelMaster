// GENERATED from 43340443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43340443, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the Normal Summon or Flip Summon of a monster and return it to its owner's hand.",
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
}, { name: "Forced Back" });
