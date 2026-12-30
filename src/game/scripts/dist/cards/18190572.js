// GENERATED from 18190572.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(18190572, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "that target's DEF becomes 0 until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "def",
        value: 0,
      });
    },
  });
}, { name: "Micro Ray" });
