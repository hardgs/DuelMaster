// GENERATED from 60168186.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(60168186, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 1000 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
  c.trigger({
    description: "Take 2000 damage.",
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
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Dark Contract with the Entities" });
