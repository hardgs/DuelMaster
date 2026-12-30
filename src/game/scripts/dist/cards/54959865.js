// GENERATED from 54959865.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54959865, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can gain 500 LP for each card in your opponent's hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Neo-Spacian Air Hummingbird" });
