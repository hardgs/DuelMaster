// GENERATED from 56856951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(56856951, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 2000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
  c.activate({
    description: "you can add it to your hand instead of conducting your normal draw during your Draw Phase.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Meteor Flare" });
