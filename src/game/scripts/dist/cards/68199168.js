// GENERATED from 68199168.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(68199168, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Tribute 2 \"Generaider\" and/or Spellcaster monsters;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 2,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Spellcaster",
          names: ["generaider"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Harr, Generaider Boss of Storms" });
