// GENERATED from 76806714.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76806714, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card is used to Ritual Summon \"Crab Turtle\". You must also offer monsters whose total Level Stars equal 8 or more as a Tribute from the field or your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "ritual",
        sel: {
          t: "search",
          who: "me",
          where: ["hand", "deck"],
          filter: {
            names: ["crab turtle"],
            kind: "monster",
            isRitual: true,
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
}, { name: "Turtle Oath" });
