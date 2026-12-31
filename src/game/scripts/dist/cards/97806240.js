// GENERATED from 97806240.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97806240, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Discard 1 card from your hand. No Trap Cards can be activated until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Forced Ceasefire" });
