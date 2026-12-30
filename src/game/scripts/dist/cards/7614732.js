// GENERATED from 7614732.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(7614732, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card cannot be destroyed by card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "indestructible_effect",
        dur: "permanent",
      });
    },
  });
  c.trigger({
    range: ["spell"],
    description: "inflict piercing battle damage.",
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
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
    },
  });
}, { name: "Greater Polymerization" });
