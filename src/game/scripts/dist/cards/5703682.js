// GENERATED from 5703682.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5703682, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Increase the original ATK and DEF of all face-up Level 2 Normal Monsters (except Tokens) on your side of the field by 1000 points until the End Phase. Destroy all Level 2 Normal Monsters on your side of the field during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            level: 2,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1000,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            level: 2,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Thousand Energy" });
