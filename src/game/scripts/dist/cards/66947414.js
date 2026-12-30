// GENERATED from 66947414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66947414, (c) => {
  c.activate({
    range: ["hand"],
    description: "you can Special Summon 1 \"B.E.S.\" monster or 1 \"Big Core\" from your Deck.",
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
            names: ["b.e.s."],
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
}, { name: "Boss Rush" });
