// GENERATED from 6540606.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(6540606, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 WATER monster; look at your opponent's hand, then send 1 card from their hand to the Graveyard.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          attribute: "WATER",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Spiritual Water Art - Aoi" });
