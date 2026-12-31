// GENERATED from 61641818.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(61641818, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with card effects while it has Xyz Material.",
    props: ["cannot_be_targeted"],
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates the effect of a monster with an Attribute that is not on their field, while they control a face-up monster (Quick Effect): You can detach 2 materials from this card; negate the activation.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Virtual World Dragon - Longlong" });
