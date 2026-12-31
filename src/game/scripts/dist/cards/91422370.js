// GENERATED from 91422370.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(91422370, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 1 \"Wind-Up\" monster with 1500 or more ATK; Special Summon 1 \"Wind-Up\" monster from your hand, then you can Special Summon 1 \"Wind-Up\" monster from your Deck with the same ATK as the monster Special Summoned by this effect.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["wind-up"],
          kind: "monster",
          atkMin: 1500,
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
          where: "hand",
          filter: {
            names: ["wind-up"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["wind-up"],
            kind: "monster",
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
}, { name: "Zenmailstrom" });
