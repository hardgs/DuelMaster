// GENERATED from 68831625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(68831625, (c) => {
  c.trigger({
    description: "Inflict 500 damage to the controller of the equipped monster.",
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
        who: "me",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "me",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot target this card with card effects.",
  });
}, { name: "DoomZ Command \"D.O.O.M.D.U.R.G.\"" });
