// GENERATED from 82159583.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(82159583, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Negate the effects of face-up cards your opponent controls, equal to the number of monsters Tributed.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned"],
      }) : $0);
    },
    event: "normal_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Clown Crew Biancaviso" });
