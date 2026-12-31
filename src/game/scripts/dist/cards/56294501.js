// GENERATED from 56294501.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56294501, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the End Phase: You can change all monsters you control to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "me",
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
        pos: "facedown",
      });
    },
  });
}, { name: "Junk Sleep" });
