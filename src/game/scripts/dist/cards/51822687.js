// GENERATED from 51822687.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51822687, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects in response to this effect's activation if this card has a Level 1 \"Purrely\" monster as material.",
  });
  c.ignition({
    range: ["monster"],
    description: "Inflict 1500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1500,
        who: "opponent",
      });
    },
  });
}, { name: "Expurrely Happiness" });
