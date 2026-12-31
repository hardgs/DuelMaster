// GENERATED from 58242947.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(58242947, (c) => {
  c.quick({
    range: ["grave", "banished"],
    speed: 2,
    description: "You can banish this card on the field and 1 Normal Trap in your GY; apply that banished Trap's effect.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Junk Collector" });
