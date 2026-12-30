// GENERATED from 38264974.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(38264974, (c) => {
  c.trigger({
    range: ["monster"],
    description: "also negate its effects.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "attacker")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_end",
      }) : $0);
    },
    event: "battle_end",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Chimera the Illusion Beast" });
