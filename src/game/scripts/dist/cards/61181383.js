// GENERATED from 61181383.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(61181383, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 500 Life Points.",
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["batteryman"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Battery Charger" });
