// GENERATED from 40672993.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40672993, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Neither player can activate Spell Cards during Main Phase 1.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Lightning Rod Lord" });
