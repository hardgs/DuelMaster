// GENERATED from 17255673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(17255673, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "While you control a monster that is equipped with an Equip Card, all monsters your opponent controls that can attack must attack monsters equipped with Equip Cards. If your \"Mikanko\" monster battles, your opponent cannot activate cards or effects until the end of the Damage Step. At the end of the D",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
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
}, { name: "Heavenly Gate of the Mikanko" });
