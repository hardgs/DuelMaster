// GENERATED from 78642798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78642798, (c) => {
  c.quick({
    range: ["monster"],
    description: "look at your opponent's hand, also this card's name becomes \"Thousand-Eyes Idol\" until the End Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Golden-Eyes Idol" });
