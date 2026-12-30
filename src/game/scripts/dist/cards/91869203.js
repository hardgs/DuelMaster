// GENERATED from 91869203.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(91869203, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 2 monsters;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 2,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1200,
        who: "opponent",
      });
    },
  });
}, { name: "Amazoness Archer" });
