// GENERATED from 82286798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(82286798, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add it to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: "destroyed",
        }, {
          t: "event",
          event: ["banished"],
        }],
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: {
          where: "banished",
          who: "me",
          kind: "monster",
          names: ["visas starfrost"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Kashtira Akstra" });
