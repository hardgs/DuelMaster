// GENERATED from 50501121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50501121, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy 1 card on the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Darklord Rebellion" });
