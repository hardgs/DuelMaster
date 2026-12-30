// GENERATED from 45178472.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45178472, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy them.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          where: "spelltrap",
          who: "both",
          kind: "spelltrap",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Full House" });
