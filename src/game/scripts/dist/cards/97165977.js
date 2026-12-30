// GENERATED from 97165977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(97165977, (c) => {
  c.trigger({
    range: ["grave"],
    description: "This card gains 200 ATK until the end of the Battle Phase.",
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
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Lunalight Panther Dancer" });
