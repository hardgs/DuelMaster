// GENERATED from 31975743.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31975743, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It cannot change its battle position this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_change_position",
        dur: "end_turn",
      });
    },
  });
}, { name: "Ape Magician" });
