// GENERATED from 96661780.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(96661780, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "halve your opponent's LP, then that monster gains ATK equal to your opponent's LP.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "lpCompare",
        op: "<",
      });
    },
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
          names: ["gate guardian"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "halveLp",
        who: "opponent",
      });
    },
  });
}, { name: "Riryoku Guardian" });
