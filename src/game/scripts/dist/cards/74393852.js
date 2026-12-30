// GENERATED from 74393852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(74393852, (c) => {
  c.continuous({
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack your opponent directly.",
  });
  c.trigger({
    range: ["monster"],
    description: "change this card to Defense Position.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "damage_dealt",
        reason: "battle",
        who: "opponent",
      }) : $0);
    },
    event: "damage_dealt",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Zoodiac Boarbow" });
