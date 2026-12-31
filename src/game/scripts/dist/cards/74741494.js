// GENERATED from 74741494.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74741494, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reduce the Level of all face-up monsters you control by 1, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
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
}, { name: "Level Tuning" });
