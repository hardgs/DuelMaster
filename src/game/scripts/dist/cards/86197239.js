// GENERATED from 86197239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(86197239, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon those monsters.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "hand",
        who: "me",
        op: "=",
        n: 0,
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Infernity Mirage" });
