// GENERATED from 50185950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(50185950, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Draw 1 card.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
        reason: "tribute",
      }) : $0);
    },
    mandatory: true,
    event: "sent_to_grave",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Relinkuriboh" });
