// GENERATED from 58761791.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58761791, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "When a card or effect is activated that includes an effect that adds a card(s) from the Deck to the hand: The activated effect becomes \"Your opponent takes 1 card from their Deck for you to add to your hand, and you must keep that card revealed.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the End Phase of this turn, shuffle it into the Deck, and if you do, draw 1 card\".",
    operation: async (g) => {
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
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Shipping Error" });
