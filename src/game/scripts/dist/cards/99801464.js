// GENERATED from 99801464.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(99801464, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "It gains 100 ATK/DEF.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
        atk: 100,
        def: 100,
        dur: "permanent",
      });
    },
  });
}, { name: "Sari of the Silverwing Axe" });
