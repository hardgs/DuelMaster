// GENERATED from 68833958.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(68833958, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "it gains 1500 ATK until the end of this turn.",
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
        atk: 1500,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Back-Up Rider" });
