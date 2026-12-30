// GENERATED from 80088625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(80088625, (c) => {
  c.trigger({
    range: ["monster"],
    description: "this card can make a second attack during each Battle Phase this turn, also if this card battles an opponent's monster this turn, that opponent's monster cannot be destroyed by that battle.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "attack_declared",
      }) : $0);
    },
    event: "attack_declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "attack_twice",
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can banish that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Binary Blader" });
