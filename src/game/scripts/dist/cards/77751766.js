// GENERATED from 77751766.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77751766, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate this card by placing 5 Schoolwork Counters on it. If a monster(s) is Special Summoned from the Extra Deck, or a card(s) is sent from the Deck to the GY, by a Spell/Trap effect: Remove 1 Schoolwork Counter from this card, then if the number of Schoolwork Counters on this card is now 0, destr",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "remove",
        kind: "Schoolwork",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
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
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["schoolwork"],
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Summer Schoolwork Successful!" });
