// GENERATED from 1474910.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(1474910, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card and 1 face-up Insect monster, except \"Bee List Soldier\"; draw 2 cards.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tributeSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Bee List Soldier" });
