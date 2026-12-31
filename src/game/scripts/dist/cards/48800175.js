// GENERATED from 48800175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(48800175, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card; add up to 2 Dragon monsters with 3000 or more ATK and 2500 or less DEF from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Dragon",
            kind: "monster",
            atkMin: 3000,
            defMax: 2500,
          },
          n: {
            min: 1,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "The Melody of Awakening Dragon" });
