// GENERATED from 70046172.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(70046172, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 face-up monster on the field; it gains 700 ATK until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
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
        atk: 700,
        dur: "end_turn",
      });
    },
  });
}, { name: "Rush Recklessly" });
