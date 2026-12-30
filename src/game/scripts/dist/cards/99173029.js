// GENERATED from 99173029.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99173029, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card from your hand during each of your End Phases.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Spiritual Energy Settle Machine" });
