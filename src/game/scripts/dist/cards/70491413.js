// GENERATED from 70491413.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70491413, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate only as Chain Link 2 or higher; apply the following effects, depending on the Chain Link number of this card, in sequence (skip over any that do not apply). You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2+: Excavate the top cards of your Deck, equal to the Chain Link number of this ", "3+: Send the top card of your Deck to the GY.", "4+: Draw 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "top",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Surprise Chain" });
