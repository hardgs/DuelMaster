// GENERATED from 67457739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(67457739, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy them.",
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
          max: 99,
        },
        where: "grave",
        who: "both",
        filter: {
          where: "grave",
          who: "both",
          kind: "monster",
          names: ["sinful spoils"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Sinful Spoils Struggle" });
