// GENERATED from 32296881.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32296881, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a Counter Trap Card is activated, immediately after it resolves, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Bountiful Artemis" });
