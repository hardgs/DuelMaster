// GENERATED from 89875646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89875646, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can Special Summon 1 \"Rokket\" monster with a different name from your Deck.",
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
            names: ["rokket"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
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
}, { name: "Triple Borrel Launch" });
