// GENERATED from 19406822.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19406822, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there are face-up monsters with the same name on the field, destroy those monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Kotodama" });
