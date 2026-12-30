// GENERATED from 80141055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(80141055, (c) => {
  c.trigger({
    range: ["grave"],
    description: "This card gains 800 ATK until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "destroyed",
        who: "opponent",
      }) : $0);
    },
    mandatory: true,
    event: "destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 800,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Bearblocker" });
