// GENERATED from 61370518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61370518, (c) => {
  c.ignition({
    range: ["monster"],
    description: "negate the effect if you roll 1, 3, or 6, and if you do, destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Skull Archfiend of Lightning" });
