// GENERATED from 44595286.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(44595286, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 LIGHT monster to the GY;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          where: "grave",
          who: "both",
          kind: "monster",
          attribute: "LIGHT",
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
}, { name: "Light of Judgment" });
