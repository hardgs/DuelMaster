// GENERATED from 53778229.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(53778229, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Discard 1 card; effects that activate in the GY this turn are negated.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Silent Graveyard" });
