// GENERATED from 18847598.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18847598, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when your opponent activates a card or effect that targets your \"Advanced Crystal Beast\" card(s) or \"Advanced Dark\" (Quick Effect): You can negate the activation.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Advanced Crystal Beast Amber Mammoth" });
