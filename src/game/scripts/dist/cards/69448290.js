// GENERATED from 69448290.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(69448290, (c) => {
  c.trigger({
    range: ["hand"],
    description: "This card cannot attack during the turn it was Special Summoned by this effect.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "returned_to_hand",
      }) : $0);
    },
    mandatory: true,
    event: "returned_to_hand",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Mist Valley Thunderbird" });
