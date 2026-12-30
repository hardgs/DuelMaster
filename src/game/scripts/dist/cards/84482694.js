// GENERATED from 84482694.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(84482694, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Tribute 1 monster;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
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
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            pos: "defense",
            race: "Psychic",
            names: ["heraldic beast"],
            exclude: "psychic or machine monsters",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Charged-Up Heraldry" });
