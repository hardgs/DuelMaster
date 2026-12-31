// GENERATED from 89086647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(89086647, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Once per Chain, when your opponent activates a card or effect: You can place Dish Counters on this card, equal to the Chain Link number of this effect. Apply this effect depending on the number of Dish Counters on this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["9 or less: Your opponent cannot target this card with card effects, also it cann", "10+: Send this card to the GY."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "sent_to_grave",
    description: "If this card is sent to the GY by its own effect: You can send the top 10 cards of your Deck to the GY.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 10,
      });
    },
  });
}, { name: "Okiku's Dish Count" });
