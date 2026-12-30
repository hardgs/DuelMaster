// GENERATED from 3019642.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(3019642, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Inflict 300 damage to your opponent.",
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
        n: 300,
        who: "opponent",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "destroy the monster equipped to it by its effect, instead.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
        reason: "battle",
      }) : $0);
    },
    mandatory: true,
    event: "battle_destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Cyberdark Keel" });
