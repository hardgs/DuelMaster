// GENERATED from 45010690.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(45010690, (c) => {
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "sent_to_grave",
    mandatory: true,
    description: "If this card is sent to the Graveyard: Draw 1 card, then place 1 card from your hand on the top of the Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Flowerbot" });
