// GENERATED from 79718768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(79718768, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy this card if your opponent activates a card or effect that targets a card(s) in the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    mandatory: true,
    description: "When this card is destroyed by this effect and sent to the Graveyard, your opponent shuffles all cards in their Graveyard into the Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Out of the Blue" });
