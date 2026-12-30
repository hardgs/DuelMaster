// GENERATED from 42829885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42829885, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Look at your opponent's hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "The Forceful Sentry" });
