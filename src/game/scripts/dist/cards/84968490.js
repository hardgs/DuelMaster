// GENERATED from 84968490.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84968490, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send the top 5 cards of your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 5,
      });
    },
  });
}, { name: "Needlebug Nest" });
