// GENERATED from 91800273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(91800273, (c) => {
  c.quick({
    range: ["hand", "grave", "banished"],
    speed: 2,
    description: "If you have no cards in your GY (Quick Effect): You can send this card from your hand to the GY; until the end of the next turn, any card sent to the GY is banished instead.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Dimension Shifter" });
