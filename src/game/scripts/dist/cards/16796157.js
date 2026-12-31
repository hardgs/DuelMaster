// GENERATED from 16796157.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(16796157, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card; add 1 \"D.D.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tributeSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Beast-Warrior Puma" });
