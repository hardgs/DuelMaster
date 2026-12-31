// GENERATED from 84404797.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(84404797, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish 1 Trap from your GY; add from your GY to your hand, 1 Trap with a different original name from that banished card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          kind: "trap",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Redeemable Jar" });
