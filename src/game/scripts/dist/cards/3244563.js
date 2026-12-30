// GENERATED from 3244563.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(3244563, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "it gains 400 ATK/DEF until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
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
        atk: 400,
        def: 400,
        dur: "end_turn",
      });
    },
  });
}, { name: "Shield Spear" });
