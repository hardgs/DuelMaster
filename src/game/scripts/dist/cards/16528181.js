// GENERATED from 16528181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16528181, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can send 1 card from your hand to the GY;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "King's Sarcophagus" });
