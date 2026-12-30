// GENERATED from 6967870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(6967870, (c) => {
  c.trigger({
    range: ["monster"],
    description: "destroy that target.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "damage_dealt",
        reason: "battle",
        who: "opponent",
      }) : $0);
    },
    event: "damage_dealt",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          where: "spelltrap",
          who: "both",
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
}, { name: "Dark Scorpion - Cliff the Trap Remover" });
