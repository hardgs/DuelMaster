// GENERATED from 59644958.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(59644958, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can pay 600 Life Points; detach 1 Xyz Material from a monster on the field.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 600,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Overlay Owl" });
