// GENERATED from 10248389.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(10248389, (c) => {
  c.ignition({
    range: ["monster"],
    description: "negate the effects of your opponent's Spell, Trap, and Effect Monster Cards.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "and",
          c: [{
            t: "control",
            who: "opponent",
            filter: {
              where: "field",
              who: "both",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          }, {
            t: "control",
            who: "opponent",
            filter: {
              where: "field",
              who: "both",
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          }],
        }, {
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 3,
            max: 3,
          },
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Cyber Blader" });
