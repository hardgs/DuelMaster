// GENERATED from 58453942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(58453942, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 800 Life Points and select 1 other face-up Psychic-Type monster you control.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 800,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Psychic Snail" });
