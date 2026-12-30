// GENERATED from 37617348.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(37617348, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Rescue-ACE\" monster from your Deck to your hand, except \"Rescue-ACE Hydrant\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["rescue-ace"],
            exclude: "rescue-ace hydrant",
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
}, { name: "Rescue-ACE Hydrant" });
