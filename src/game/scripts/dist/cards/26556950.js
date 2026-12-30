// GENERATED from 26556950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(26556950, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict 600 damage to your opponent immediately after it resolves.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "unknown",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Number 84: Pain Gainer" });
