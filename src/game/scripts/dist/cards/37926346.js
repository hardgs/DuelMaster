// GENERATED from 37926346.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(37926346, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "When a Level 5 or higher monster(s) would be Special Summoned (Quick Effect): You can detach 1 material from this card; negate the Special Summon, and if you do, destroy it.",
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
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Steelswarm Roach" });
