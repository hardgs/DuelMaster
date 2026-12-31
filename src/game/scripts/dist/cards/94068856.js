// GENERATED from 94068856.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94068856, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Increase the Level of 1 face-up \"Fortune Lady\" monster you control by 3, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["fortune lady"],
            kind: "monster",
            level: 1,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        delta: 3,
        dur: "end_turn",
      });
    },
  });
}, { name: "Time Passage" });
