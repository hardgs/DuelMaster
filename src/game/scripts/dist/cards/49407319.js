// GENERATED from 49407319.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(49407319, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Take 2000 damage",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: ["destroyed", "battle_destroyed"],
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "me",
      });
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "Destroy this card",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: ["destroyed", "battle_destroyed"],
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Star Mine" });
