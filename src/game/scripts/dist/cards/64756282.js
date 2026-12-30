// GENERATED from 64756282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(64756282, (c) => {
  c.quick({
    range: ["monster"],
    description: "Special Summon 1 \"Witchcrafter\" monster from your Deck, except \"Witchcrafter Genni\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      }) : $0);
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
            names: ["witchcrafter"],
            exclude: "witchcrafter genni",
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
}, { name: "Witchcrafter Genni" });
