// GENERATED from 31548215.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(31548215, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate its effect",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Gravedigger's Trap Hole" });
