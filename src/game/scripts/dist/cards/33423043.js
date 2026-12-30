// GENERATED from 33423043.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33423043, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Look at your opponent's hand, and if they have the declared card in their hand, remove that 1 card from play.",
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "D.D. Designator" });
