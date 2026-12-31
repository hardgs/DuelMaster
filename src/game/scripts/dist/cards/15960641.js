// GENERATED from 15960641.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15960641, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Your opponent cannot activate Trap Cards during the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "trap",
        dur: "end_turn",
      });
    },
  });
}, { name: "Mirage Dragon" });
