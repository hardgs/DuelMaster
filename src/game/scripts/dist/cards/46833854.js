// GENERATED from 46833854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(46833854, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy those targets.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "me",
          kind: "any",
        },
        n: {
          min: 2,
          max: 99,
          minOnly: true,
        },
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "spelltrap",
        who: "opponent",
        filter: {
          where: "spelltrap",
          who: "opponent",
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Fabled Topi" });
