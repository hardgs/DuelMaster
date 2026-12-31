// GENERATED from 53347303.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53347303, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When a card or effect is activated that targets this card (Quick Effect): You can negate that effect.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Blue-Eyes Shining Dragon" });
