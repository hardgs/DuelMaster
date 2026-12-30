// GENERATED from 39913299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39913299, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add it to your hand, then you can add to your hand, or Special Summon, 1 DIVINE monster from your Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "The True Name" });
