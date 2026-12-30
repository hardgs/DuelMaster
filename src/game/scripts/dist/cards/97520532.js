// GENERATED from 97520532.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(97520532, (c) => {
  c.ignition({
    range: ["monster"],
    description: "also take 1 \"Gimmick Puppet\" monster from your Deck, and either add it to your hand or send it to the GY, then, if all monsters you control are \"Gimmick Puppet\" monsters (min. 1), you can Special Summon 1 \"Gimmick Puppet\" monster from your hand.",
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
        op: "add",
        sel: {
          t: "search",
          who: "both",
          where: "hand",
          filter: {
            where: "hand",
            who: "both",
            kind: "monster",
            names: ["gimmick puppet"],
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Gimmick Puppet Chimera Doll" });
