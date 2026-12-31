// GENERATED from 20450925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(20450925, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "You can discard this card; you take no effect damage this turn.",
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
}, { name: "Hanewata" });
