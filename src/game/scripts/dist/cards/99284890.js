// GENERATED from 99284890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99284890, (c) => {
  c.ignition({
    range: ["hand"],
    description: "By sending 1 \"Pot of Greed\" from your hand to the Graveyard, draw 3 cards from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Avatar of The Pot" });
