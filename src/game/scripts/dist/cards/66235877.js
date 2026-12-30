// GENERATED from 66235877.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66235877, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Flip Effect Monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Fiend Skull Dragon" });
