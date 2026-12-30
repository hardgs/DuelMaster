// GENERATED from 55008284.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55008284, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon as many cards as possible from your Deck with the same name as the selected monster.",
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
          },
          n: {
            min: 1,
            max: 99,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "The League of Uniform Nomenclature" });
