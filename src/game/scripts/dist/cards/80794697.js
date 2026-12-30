// GENERATED from 80794697.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(80794697, (c) => {
  c.trigger({
    range: ["grave"],
    description: "You can discard 1 Cyberse monster",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["left_field"],
      }) : $0);
    },
    event: "left_field",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Cyberse",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Flame Bufferlo" });
