// GENERATED from 10300821.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(10300821, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 2 materials from this card",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "event",
        },
        approx: true,
      });
    },
  });
}, { name: "Number C79: Battlin' Boxer General Kaiser" });
