// GENERATED from 89086647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(89086647, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
  });
  c.ignition({
    range: ["monster"],
    description: "Send this card to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.activate({
    description: "You can send the top 10 cards of your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 10,
        who: "me",
      });
    },
  });
}, { name: "Okiku's Dish Count" });
