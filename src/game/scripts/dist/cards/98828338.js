// GENERATED from 98828338.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98828338, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can add 1 Level 5 or higher Pyro monster from your GY to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            race: "Pyro",
            levelMin: 5,
            exclude: "gy",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Extinguishing the Ashened" });
