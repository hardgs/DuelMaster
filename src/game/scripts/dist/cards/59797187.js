// GENERATED from 59797187.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(59797187, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Change that monster to face-down Defense Position.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "attacker")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_end",
      }) : $0);
    },
    mandatory: true,
    event: "battle_end",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Gonogo" });
