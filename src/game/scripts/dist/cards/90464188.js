// GENERATED from 90464188.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90464188, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Spell and Trap Cards that target only 1 face-up DARK monster you control, and destroy them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Obsidian Dragon" });
