// GENERATED from 56588755.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(56588755, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "and if you do, negate the effects of that monster your opponent controls.",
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
        where: "banished",
        who: "opponent",
        filter: {
          where: "banished",
          who: "opponent",
          kind: "monster",
          isEffect: true,
          isLink: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Dogmatika Genesis" });
