// GENERATED from 7903368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(7903368, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Take 1000 damage",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["summoned"],
      }) : $0);
    },
    mandatory: true,
    event: "summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "me",
      });
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Crystal Skull" });
