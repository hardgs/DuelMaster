// GENERATED from 5758500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(5758500, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "banish them.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 5,
        },
        where: "grave",
        who: "both",
        filter: {
          where: "grave",
          who: "both",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Soul Release" });
