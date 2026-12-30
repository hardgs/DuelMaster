// GENERATED from 45796834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(45796834, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_monster"],
    description: "Your opponent cannot activate monster effects during the Battle Phase.",
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "negate that effect.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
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
    },
  });
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects during the Battle Phase.",
  });
}, { name: "Maha Vailo, Light of the Heavens" });
