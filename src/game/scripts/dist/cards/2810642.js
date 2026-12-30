// GENERATED from 2810642.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(2810642, (c) => {
  c.trigger({
    range: ["monster"],
    description: "and if you do, destroy the attacking monster, then end the Battle Phase.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "attack_declared",
        who: "opponent",
      }) : $0);
    },
    event: "attack_declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "PSY-Framegear Beta" });
