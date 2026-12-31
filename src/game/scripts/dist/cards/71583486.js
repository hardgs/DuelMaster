// GENERATED from 71583486.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(71583486, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent to the GY: You can activate 1 of these effects; ● Place this card on the bottom of your Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Outstanding Dog Marron\" from your Deck to your hand, and if you do, place"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["outstanding dog marron"],
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Outstanding Dog Mary" });
