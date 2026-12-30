// GENERATED from 87350908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(87350908, (c) => {
  c.trigger({
    range: ["grave"],
    description: "inflict 2000 damage to your opponent.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_destroyed",
      }) : $0);
    },
    mandatory: true,
    event: "battle_destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Masked Chopper" });
