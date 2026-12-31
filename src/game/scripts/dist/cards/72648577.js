// GENERATED from 72648577.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72648577, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Shuffle 3 cards into the Deck (any combination of \"D/D\" monsters in your hand, field, or Graveyard, and/or \"D/D\" cards in your Pendulum Zone), then you can add 2 \"D/D\" monsters from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["d/d"],
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "D/D/D Human Resources" });
