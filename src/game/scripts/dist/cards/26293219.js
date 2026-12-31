// GENERATED from 26293219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(26293219, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "When this card is Special Summoned from your hand, inflict 1000 damage to your opponent.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Burning Skull Head" });
