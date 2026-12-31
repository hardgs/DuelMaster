// GENERATED from 15866454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15866454, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return 1 Spell/Trap Card your opponent controls to the hand. This card's activation and effect cannot be negated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Spiritualism" });
