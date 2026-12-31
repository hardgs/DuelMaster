// GENERATED from 61166988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(61166988, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 Beast or Beast-Warrior-Type monster; it gains ATK equal to its current DEF until the End Phase.",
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
          race: "Beast-Warrior",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During the End Phase, destroy it.",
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
}, { name: "Wild Nature's Release" });
