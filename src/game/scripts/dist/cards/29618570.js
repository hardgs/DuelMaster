// GENERATED from 29618570.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29618570, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Discard 1 card from your hand during your Main Phase 1. This monster can attack twice during the Battle Phase of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Gray Wing" });
