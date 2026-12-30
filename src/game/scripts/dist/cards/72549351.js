// GENERATED from 72549351.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(72549351, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Tribute 2 Dragon monsters;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 2,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Dragon",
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Dragon",
            level: 8,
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
}, { name: "Dragonic Tactics" });
