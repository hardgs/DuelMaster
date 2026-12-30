// GENERATED from 6320631.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6320631, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can add 1 \"Iron Core of Koa'ki Meiru\" or 1 Level 4 or lower \"Koa'ki Meiru\" monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["iron core of koa'ki meiru"],
            levelMax: 4,
            exclude: "deck",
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
}, { name: "Koa'ki Meiru Boulder" });
