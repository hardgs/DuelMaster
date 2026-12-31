// GENERATED from 94156050.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94156050, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Halve the ATK of all face-up monsters currently on the field, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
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
        key: "atk",
        factor: 0.5,
        dur: "end_turn",
      });
    },
  });
}, { name: "Reverse Glasses" });
