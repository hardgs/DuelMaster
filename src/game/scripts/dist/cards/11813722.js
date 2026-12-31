// GENERATED from 11813722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11813722, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate only if you control a face-up \"Naturia\" monster. Your opponent cannot activate Trap Cards this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "trap",
        dur: "end_turn",
      });
    },
  });
}, { name: "Barkion's Bark" });
