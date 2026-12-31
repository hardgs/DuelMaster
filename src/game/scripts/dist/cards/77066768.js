// GENERATED from 77066768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77066768, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can declare 1 card type (Monster, Spell, or Trap); both players reveal the bottom card of their Decks, and if it was the declared card type, they add it to their hand. Otherwise, they place it on top of their Deck.",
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
        pos: "top",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this face-up card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can make your opponent place 1 card from their hand on the bottom of the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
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
        pos: "bottom",
      });
    },
  });
}, { name: "Card Scanner" });
