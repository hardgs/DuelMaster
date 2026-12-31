// GENERATED from 54762426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54762426, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Draw 2 cards from your Deck and discard 1 card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Treasure Map" });
