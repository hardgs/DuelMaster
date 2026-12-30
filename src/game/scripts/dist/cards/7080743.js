// GENERATED from 7080743.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(7080743, (c) => {
  c.trigger({
    range: ["monster"],
    description: "It gains 800 ATK.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    mandatory: true,
    event: "special_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Express Train Trolley Olley" });
