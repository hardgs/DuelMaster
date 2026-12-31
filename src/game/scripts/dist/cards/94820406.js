// GENERATED from 94820406.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94820406, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Fusion Summon 1 Fiend Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material. Your opponent cannot target it with card effects this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            race: "Fiend",
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: ["hand", "monster"],
          filter: {
            kind: "monster",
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
}, { name: "Dark Fusion" });
