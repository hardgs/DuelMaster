// GENERATED from 15150365.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15150365, (c) => {
  c.trigger({
    range: ["monster"],
    description: "your opponent discards 1 card randomly from his/her hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "damage_dealt",
        reason: "battle",
        who: "opponent",
      }) : $0);
    },
    mandatory: true,
    event: "damage_dealt",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "White Magical Hat" });
