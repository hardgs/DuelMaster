// GENERATED from 17739335.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(17739335, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy it.",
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
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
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
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Zerrziel, Ruler of the Evil Eyed" });
