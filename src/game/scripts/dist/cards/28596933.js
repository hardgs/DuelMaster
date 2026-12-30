// GENERATED from 28596933.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28596933, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, destroy all Spell and Trap Cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spelltrap",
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
}, { name: "A Wingbeat of Giant Dragon" });
