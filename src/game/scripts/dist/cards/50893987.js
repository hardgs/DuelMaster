// GENERATED from 50893987.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(50893987, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned by the effect of a \"Gladiator Beast\" monster, you can discard 1 \"Gladiator Beast\" card to add 1 \"Gladiator Beast\" monster from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["gladiator beast"],
          race: "Beast",
          kind: "monster",
        },
      });
    },
  });
}, { name: "Gladiator Beast Tygerius" });
