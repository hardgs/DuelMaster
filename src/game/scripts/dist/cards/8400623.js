// GENERATED from 8400623.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(8400623, (c) => {
  c.trigger({
    range: ["monster"],
    description: "destroy 1 card on the field.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "both",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "both",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Evil Dragon Ananta" });
