// GENERATED from 12397569.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(12397569, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Crystal God Tistina\" from your hand or Deck.",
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
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["crystal god tistina"],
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
  c.activate({
    range: ["hand"],
    description: "You can Special Summon 1 \"Tistina\" monster from your Deck or GY.",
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
            names: ["tistina"],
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
}, { name: "Divine Domain Baatistina" });
