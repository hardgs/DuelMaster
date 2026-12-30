// GENERATED from 7653207.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(7653207, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "it gains 1000 ATK.",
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
          race: "Aqua",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Aqua Jet" });
