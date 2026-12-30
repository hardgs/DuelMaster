// GENERATED from 1992816.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(1992816, (c) => {
  c.quick({
    range: ["monster"],
    description: "Negate the attack (this is a Quick Effect).",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.continuous({
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "this card can attack your opponent directly this turn.",
  });
}, { name: "Number 9: Dyson Sphere" });
