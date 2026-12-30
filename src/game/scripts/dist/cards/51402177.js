// GENERATED from 51402177.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51402177, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 500 Life Points to Special Summon this card when \"Pyramid of Light\" is on the field.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 500,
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
}, { name: "Sphinx Teleia" });
