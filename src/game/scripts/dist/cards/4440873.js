// GENERATED from 4440873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4440873, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When your opponent adds a card(s) from their Deck to their hand, including drawing: They must discard 1 of those cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Drastic Drop Off" });
