// GENERATED from 87465873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(87465873, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "negate its effects.",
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
        where: "extra",
        who: "opponent",
        filter: {
          where: "extra",
          who: "opponent",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Attribute Rejection" });
