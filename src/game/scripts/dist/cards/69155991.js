// GENERATED from 69155991.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(69155991, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When an Effect Monster's effect or a Spell/Trap Card is activated, destroy this face-up card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    description: "If this card is destroyed by the effect of a \"Scrap\" card and sent to the Graveyard, you can send 1 \"Scrap\" monster from your Deck to the Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["scrap"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Scrap Shark" });
