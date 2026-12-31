// GENERATED from 42664989.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42664989, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish all other cards you control and in your hand (min. 1 from each); draw until you have 2 cards in your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Card of Sanctity" });
