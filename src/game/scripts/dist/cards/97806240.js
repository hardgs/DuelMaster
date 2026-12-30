// GENERATED from 97806240.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97806240, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Forced Ceasefire" });
