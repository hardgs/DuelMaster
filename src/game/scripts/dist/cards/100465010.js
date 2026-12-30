// GENERATED from 100465010.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op } from '../kit.js';

export default defineCard(100465010, (c) => {
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by card effects while you have a DARK monster with 0 ATK or DEF in your GY.",
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can negate the activation",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Void Ogre Dragon Zero" });
