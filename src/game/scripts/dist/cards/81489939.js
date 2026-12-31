// GENERATED from 81489939.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81489939, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Reduce the Levels of all monsters your opponent controls by 1.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: -1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Stygian Dirge" });
