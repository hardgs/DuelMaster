// GENERATED from 71071546.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(71071546, (c) => {
  c.trigger({
    range: ["monster"],
    description: "its ATK becomes 2000.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["flipped", "flip_summoned"],
      }) : $0);
    },
    mandatory: true,
    event: ["flipped", "flip_summoned"],
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 2000,
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Orbital 7" });
