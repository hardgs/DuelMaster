// GENERATED from 87188910.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(87188910, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can discard 2 cards",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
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
          kind: "any",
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
}, { name: "Ravenous Crocodragon Archethys" });
