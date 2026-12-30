// GENERATED from 93087299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(93087299, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy this card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
          },
          n: {
            min: 5,
            max: 99,
            minOnly: true,
          },
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Swords of Burning Light" });
