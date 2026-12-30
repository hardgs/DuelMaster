// GENERATED from 17257342.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(17257342, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Gain 1000 LP.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "opponent",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "opponent",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Diana the Light Spirit" });
