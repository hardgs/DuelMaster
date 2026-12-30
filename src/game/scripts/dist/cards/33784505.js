// GENERATED from 33784505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33784505, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate the effect of the \"Pot of Greed\" and draw 1 card from your Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Jar Robber" });
