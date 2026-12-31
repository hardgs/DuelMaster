// GENERATED from 13026402.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13026402, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When your opponent activates a Trap Card, Tribute this face-up card to negate the activation of the Trap Card and destroy it.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isTrap());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "A-Team: Trap Disposal Unit" });
