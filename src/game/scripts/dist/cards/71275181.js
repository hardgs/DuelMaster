// GENERATED from 71275181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71275181, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add it to your hand or Special Summon it, or if it wasn't, banish it, also shuffle the rest into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Fifty Fifty?" });
