// GENERATED from 56916805.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(56916805, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "it gains 200 ATK/DEF for each card your opponent currently has in their hand, until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 200,
        def: 200,
        dur: "permanent",
      });
    },
  });
}, { name: "Energy Drain" });
