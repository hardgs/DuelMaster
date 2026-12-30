// GENERATED from 92501449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(92501449, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 2000 LP, then declare 1 Normal Monster Card name;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 2000,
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            pos: "defense",
            isNormal: true,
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
}, { name: "Primite Roar" });
