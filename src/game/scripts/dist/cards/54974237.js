// GENERATED from 54974237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(54974237, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 DARK monster with 2500 or more ATK, and declare 1 type of card (Spell or Trap);",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          attribute: "DARK",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Eradicator Epidemic Virus" });
