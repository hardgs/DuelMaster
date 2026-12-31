// GENERATED from 5846183.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(5846183, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "During damage calculation, if an \"Appliancer\" monster you control battles an opponent's monster (Quick Effect): You can discard this card; for that battle, that monster you control cannot be destroyed, also you take no battle damage.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If an \"Appliancer\" monster(s) you control would be destroyed by a card effect, you can banish this card from your field or GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Appliancer Breakerbuncle" });
