// GENERATED from 51011872.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(51011872, (c) => {
  c.trigger({
    range: ["monster"],
    description: "gain 200 LP.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned", "special_summoned"],
      }) : $0);
    },
    mandatory: true,
    event: ["normal_summoned", "special_summoned"],
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 200,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
}, { name: "Trickstar Crimson Heart" });
