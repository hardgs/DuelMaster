// GENERATED from 12255007.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(12255007, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can Tribute 1 \"Performapal\" monster;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["performapal"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Performapal Fireflux" });
