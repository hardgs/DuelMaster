// GENERATED from 16329071.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16329071, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Shuffle into the Deck, 5 of your \"World Legacy\" cards with different names that are banished, in your hand or GY, and/or face-up on your field, except \"World Legacy Trap Globe\", then draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "World Legacy Trap Globe" });
