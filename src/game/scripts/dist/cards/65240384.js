// GENERATED from 65240384.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(65240384, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "and if you do, negate the activation.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.trigger({
    range: ["monster"],
    description: "change it to Attack Position at the end of the Damage Step.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "attack_declared",
      }) : $0);
    },
    mandatory: true,
    event: "attack_declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Big Shield Gardna" });
