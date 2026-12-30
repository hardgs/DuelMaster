// GENERATED from 46656406.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(46656406, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy that monster(s)",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Mirror of Oaths" });
