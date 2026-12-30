// GENERATED from 10809984.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(10809984, (c) => {
  c.trigger({
    range: ["monster"],
    description: "look at your opponent's hand",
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
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Great Phantom Thief" });
