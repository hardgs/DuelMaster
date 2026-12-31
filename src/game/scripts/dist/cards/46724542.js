// GENERATED from 46724542.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(46724542, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During each Battle Phase, if this card has not declared an attack (Quick Effect): You can target 1 Machine monster you control with 2100 or more ATK; for the rest of this turn, that monster gains 2100 ATK/DEF, also neither player takes any battle damage from attacks involving this monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Machine",
          kind: "monster",
          atkMin: 2100,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 2100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Cyber Dragon Sieger" });
