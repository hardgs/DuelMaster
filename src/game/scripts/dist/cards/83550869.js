// GENERATED from 83550869.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(83550869, (c) => {
  c.trigger({
    range: ["monster"],
    description: "banish 1 card on the field.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["flipped", "flip_summoned"],
      }) : $0);
    },
    event: ["flipped", "flip_summoned"],
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Ryko, Twilightsworn Fighter" });
