// GENERATED from 95254840.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(95254840, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Change all monsters you control to Defense Position.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            pos: "defense",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Last Minute Cancel" });
