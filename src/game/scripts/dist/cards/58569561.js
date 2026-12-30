// GENERATED from 58569561.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(58569561, (c) => {
  c.ignition({
    range: ["monster"],
    description: "change its battle position.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "lpCompare",
        op: ">",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "toggle",
      });
    },
  });
}, { name: "Aromage Rosemary" });
