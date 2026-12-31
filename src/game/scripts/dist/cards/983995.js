// GENERATED from 983995.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(983995, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When your opponent activates a Spell Card, Trap Card, or monster effect that returns a card(s) from the field to the hand: Negate that effect, and if you do, send 1 card from your opponent's hand (at random) or from their side of the field to the Graveyard.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isSpell());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When this Set card is destroyed by your opponent's card effect and sent to the Graveyard: Draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Rebound" });
