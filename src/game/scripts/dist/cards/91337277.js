// GENERATED from 91337277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(91337277, (c) => {
  c.trigger({
    range: ["monster"],
    description: "this card's ATK becomes 10,000 until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned"],
      }) : $0);
    },
    event: "normal_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
        },
        key: "atk",
        value: 10000,
      });
    },
  });
}, { name: "Big Inflate Dragon" });
