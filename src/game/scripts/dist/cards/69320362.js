// GENERATED from 69320362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69320362, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Change all face-up \"Wind-Up\" monsters you control to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["wind-up"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Legendary Wind-Up Key" });
