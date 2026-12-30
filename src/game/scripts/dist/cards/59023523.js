// GENERATED from 59023523.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(59023523, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can discard 1 card to target 1 face-up monster on the field;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 2000,
      });
    },
  });
}, { name: "Cybernetic Magician" });
