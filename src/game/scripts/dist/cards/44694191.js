// GENERATED from 44694191.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(44694191, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Special Summon this card.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned", "special_summoned"],
      }) : $0)) ? kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      }) : $1);
    },
    event: ["normal_summoned", "special_summoned"],
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Fleeting Phantom Mask Master" });
